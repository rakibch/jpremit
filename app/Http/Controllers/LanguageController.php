<?php

namespace App\Http\Controllers;

use App\Http\Requests\LanguageRequest;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\File;
use PhpOffice\PhpSpreadsheet\IOFactory;

class LanguageController extends Controller
{
    /**
     * @param Request $request
     * @return string
     */
    public function convert(LanguageRequest $request)
    {
        try {
            // Store file
            if ($request->hasFile('lang_file')) {
                $request->file('lang_file')->move(resource_path('js/lang'), 'translations.xlsx');
                File::copy(resource_path('js/lang/translations.xlsx'), resource_path('js/lang/archive/' . now()->format('Y_m_d_His') . '_translations.xlsx'));
            }

            // Load excel file
            $spreadsheet = IOFactory::load(resource_path('js/lang/translations.xlsx'));

            // Get all sheets
            $sheets = $spreadsheet->getAllSheets();

            $currentKey = "";
            $firstRowCount = 0;
            $languages = [];
            $keys = [];

            // Loop on sheets
            foreach ($sheets as $key => $sheet) {
                $sheet = $spreadsheet->getSheetByName($sheet->getTitle());

                // Loop on rows
                foreach ($sheet->getRowIterator() as $row) {
                    $cellIterator = $row->getCellIterator();
                    // $cellIterator->setIterateOnlyExistingCells(TRUE);

                    // Loop on cells
                    foreach ($cellIterator as $cell) {
                        if ($firstRowCount > 0) {
                            if ($cell->getColumn() == "A") {
                                $currentKey = $cell->getValue();
                            } else {
                                if (empty($cell->getValue())) continue;
                                $languages[$cell->getColumn()][$currentKey] = $cell->getValue();
                            }
                        } else {
                            if (empty($cell->getValue())) continue;
                            if ($cell->getColumn() == "A") continue;

                            $languages[$cell->getColumn()] = [];
                            $keys[$cell->getColumn()] = $cell->getValue();
                        }
                    }

                    $firstRowCount = 1;
                }
            }

            // Renaming array keys
            foreach (array_keys($languages) as $array_key) {
                switch ($keys[$array_key]) {
                    case "English":
                        $languages['en'] = $languages[$array_key];
                        break;
                    case "Japanese":
                        $languages['ja'] = $languages[$array_key];
                        break;
                    case "Vietnamese":
                        $languages['vi'] = $languages[$array_key];
                        break;
                    case "Brazilian":
                        $languages['pt'] = $languages[$array_key];
                        break;
                    case "Korean":
                        $languages['ko'] = $languages[$array_key];
                        break;
                    case "Chinese":
                        $languages['cn'] = $languages[$array_key];
                        break;
                    case "Bangla":
                        $languages['bn'] = $languages[$array_key];
                        break;
                    case "Hindi":
                        $languages['hi'] = $languages[$array_key];
                        break;
                    case "Urdu":
                        $languages['ur'] = $languages[$array_key];
                        break;
                    case "Indonesian":
                        $languages['id'] = $languages[$array_key];
                        break;
                    default:
                        $languages[$keys[$array_key]] = $languages[$array_key];
                }
                unset($languages[$array_key]);
            }

            // Write object into language file
            File::put(resource_path('js/lang/index.js'), 'export default ' . json_encode($languages, JSON_UNESCAPED_UNICODE));

            return response()->json([
                'status' => true,
                'message' => "Language is converted successfully.",
            ]);
        } catch (\Exception $exception) {
            report($exception);

            return response()->json([
                'status' => true,
                'message' => $exception->getMessage(),
            ]);
        }
    }
}
