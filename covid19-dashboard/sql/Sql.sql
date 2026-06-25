SELECT [location],[date],total_cases,new_cases,total_deaths,population from CovidDeaths$
ORDER BY 1,2

-- total death percentage in Egypt
SELECT [location],[date],total_cases,total_deaths,(total_deaths/total_cases)*100 as death_percent
from CovidDeaths$
WHERE [location] LIKE 'egypt'
ORDER BY 1,2

-- total cases vs populatuion 
SELECT [location],[date],population,total_cases,(total_cases/population)*100 as pop_percent 
from CovidDeaths$
ORDER BY 1,2

-- highest infection rate to pop
SELECT [location],population,MAX(total_cases) as highestinfection,MAX((total_cases/population))*100 as percentofinfectiontopop
from CovidDeaths$
GROUP BY [location],population
ORDER BY percentofinfectiontopop DESC

-- highest death count by country
SELECT [location],MAX(CAST(total_deaths as int)) as totaldeath
from CovidDeaths$
WHERE continent is not NULL
GROUP BY [location]
ORDER BY totaldeath DESC

-- highest death count by continent 
SELECT continent,MAX(CAST(total_deaths as int)) as totaldeath
from CovidDeaths$
WHERE continent is NOT NULL
GROUP BY continent
ORDER BY totaldeath DESC

-- total death percent 
SELECT SUM(new_cases) as totalcases ,SUM(CAST(new_deaths as int)) as totaldeathes ,SUM(CAST(new_deaths as int))/SUM(new_cases)*100 as deathpercent
FROM CovidDeaths$ 
WHERE continent is not NULL

--looking at total population vs vaccinations
select dea.continent ,dea.[location],dea.[date],dea.population,vac.new_vaccinations,
SUM(CAST(vac.new_vaccinations as int)) OVER(PARTITION BY dea.LOCATION ORDER BY dea.LOCATION,dea.date) as sumpop
from CovidDeaths$ dea 
join CovidVaccinations$ vac
on dea.[location] = vac.[location]
and dea.[date] = vac.[date]
where dea.continent is not NULL
ORDER BY 2,3

--cte
with popvsvac (continent,location,date,population,new_vaccinations,sumpop)as(
    select dea.continent ,dea.[location],dea.[date],dea.population,vac.new_vaccinations,
SUM(CAST(vac.new_vaccinations as int)) OVER(PARTITION BY dea.LOCATION ORDER BY dea.LOCATION,dea.date) as sumpop
from CovidDeaths$ dea 
join CovidVaccinations$ vac
on dea.[location] = vac.[location]
and dea.[date] = vac.[date]
where dea.continent is not NULL
)
SELECT * ,(sumpop/population)*100 as sumpercent
FROM popvsvac