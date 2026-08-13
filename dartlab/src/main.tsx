import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import { BrowserRouter, Routes, Route } from 'react-router-dom'
import './index.css'
import { Dashboard } from './pages/Dashboard'
import { CourseList } from './pages/CourseList'
import { ChapterView } from './pages/ChapterView'
import { ExercisesPage } from './pages/ExercisesPage'

createRoot(document.getElementById('root')!).render(
  <StrictMode>
    <BrowserRouter>
      <Routes>
        <Route path="/" element={<Dashboard />} />
        <Route path="/course" element={<CourseList />} />
        <Route path="/course/:chapterId" element={<ChapterView />} />
        <Route path="/exercises" element={<ExercisesPage />} />
      </Routes>
    </BrowserRouter>
  </StrictMode>,
)
