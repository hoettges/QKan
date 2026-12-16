<?xml version='1.0' encoding='UTF-8'?>
<!DOCTYPE qgis PUBLIC "http://mrcc.com/qgis.dtd" "SYSTEM">
<qgis styleCategories="AllStyleCategories" maxScale="0" minScale="100000000" labelsEnabled="1" simplifyLocal="1" simplifyAlgorithm="0" readOnly="0" version="3.28.13-Firenze" simplifyDrawingHints="1" symbologyReferenceScale="-1" hasScaleBasedVisibilityFlag="0" simplifyDrawingTol="1" simplifyMaxScale="1">
<flags>
        <Identifiable>1</Identifiable>
        <Removable>1</Removable>
        <Searchable>1</Searchable>
        <Private>0</Private>
      </flags>
      <temporal limitMode="0" fixedDuration="0" durationUnit="min" mode="4" startExpression="to_date(&quot;untersuchtag&quot;)" accumulate="0" endField="" endExpression="to_date(&quot;untersuchtag&quot;)" enabled="0" startField="" durationField="pk">
        <fixedRange>
          <start/>
          <end/>
        </fixedRange>
      </temporal>
      <elevation zoffset="0" binding="Centroid" showMarkerSymbolInSurfacePlots="0" zscale="1" extrusionEnabled="0" extrusion="0" clamping="Terrain" type="IndividualFeatures" symbology="Line" respectLayerSymbol="1">
        <data-defined-properties>
          <Option type="Map">
            <Option value="" type="QString" name="name"/>
            <Option name="properties"/>
            <Option value="collection" type="QString" name="type"/>
          </Option>
        </data-defined-properties>
        <profileLineSymbol>
          <symbol force_rhr="0" is_animated="0" clip_to_extent="1" frame_rate="10" alpha="1" type="line" name="">
            <data_defined_properties>
              <Option type="Map">
                <Option value="" type="QString" name="name"/>
                <Option name="properties"/>
                <Option value="collection" type="QString" name="type"/>
              </Option>
            </data_defined_properties>
            <layer class="SimpleLine" id="{a17ac4ef-62d5-4ca1-b90e-282e0b7997eb}" locked="0" pass="0" enabled="1">
              <Option type="Map">
                <Option value="0" type="QString" name="align_dash_pattern"/>
                <Option value="square" type="QString" name="capstyle"/>
                <Option value="5;2" type="QString" name="customdash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="customdash_map_unit_scale"/>
                <Option value="MM" type="QString" name="customdash_unit"/>
                <Option value="0" type="QString" name="dash_pattern_offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="dash_pattern_offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="dash_pattern_offset_unit"/>
                <Option value="0" type="QString" name="draw_inside_polygon"/>
                <Option value="bevel" type="QString" name="joinstyle"/>
                <Option value="141,90,153,255,rgb:0.55294117647058827,0.35294117647058826,0.59999999999999998,1" type="QString" name="line_color"/>
                <Option value="solid" type="QString" name="line_style"/>
                <Option value="0.6" type="QString" name="line_width"/>
                <Option value="MM" type="QString" name="line_width_unit"/>
                <Option value="0" type="QString" name="offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="offset_unit"/>
                <Option value="0" type="QString" name="ring_filter"/>
                <Option value="0" type="QString" name="trim_distance_end"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_end_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_end_unit"/>
                <Option value="0" type="QString" name="trim_distance_start"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_start_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_start_unit"/>
                <Option value="0" type="QString" name="tweak_dash_pattern_on_corners"/>
                <Option value="0" type="QString" name="use_custom_dash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="width_map_unit_scale"/>
              </Option>
              <data_defined_properties>
                <Option type="Map">
                  <Option value="" type="QString" name="name"/>
                  <Option name="properties"/>
                  <Option value="collection" type="QString" name="type"/>
                </Option>
              </data_defined_properties>
            </layer>
          </symbol>
        </profileLineSymbol>
        <profileFillSymbol>
          <symbol force_rhr="0" is_animated="0" clip_to_extent="1" frame_rate="10" alpha="1" type="fill" name="">
            <data_defined_properties>
              <Option type="Map">
                <Option value="" type="QString" name="name"/>
                <Option name="properties"/>
                <Option value="collection" type="QString" name="type"/>
              </Option>
            </data_defined_properties>
            <layer class="SimpleFill" id="{d94f4e33-2184-48c2-80cd-99aa4c4f6bd8}" locked="0" pass="0" enabled="1">
              <Option type="Map">
                <Option value="3x:0,0,0,0,0,0" type="QString" name="border_width_map_unit_scale"/>
                <Option value="141,90,153,255,rgb:0.55294117647058827,0.35294117647058826,0.59999999999999998,1" type="QString" name="color"/>
                <Option value="bevel" type="QString" name="joinstyle"/>
                <Option value="0,0" type="QString" name="offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="offset_unit"/>
                <Option value="101,64,109,255,rgb:0.396078431372549,0.25098039215686274,0.42745098039215684,1" type="QString" name="outline_color"/>
                <Option value="solid" type="QString" name="outline_style"/>
                <Option value="0.2" type="QString" name="outline_width"/>
                <Option value="MM" type="QString" name="outline_width_unit"/>
                <Option value="solid" type="QString" name="style"/>
              </Option>
              <data_defined_properties>
                <Option type="Map">
                  <Option value="" type="QString" name="name"/>
                  <Option name="properties"/>
                  <Option value="collection" type="QString" name="type"/>
                </Option>
              </data_defined_properties>
            </layer>
          </symbol>
        </profileFillSymbol>
        <profileMarkerSymbol>
          <symbol force_rhr="0" is_animated="0" clip_to_extent="1" frame_rate="10" alpha="1" type="marker" name="">
            <data_defined_properties>
              <Option type="Map">
                <Option value="" type="QString" name="name"/>
                <Option name="properties"/>
                <Option value="collection" type="QString" name="type"/>
              </Option>
            </data_defined_properties>
            <layer class="SimpleMarker" id="{6f52861f-3402-4d77-9998-312b6e125d44}" locked="0" pass="0" enabled="1">
              <Option type="Map">
                <Option value="0" type="QString" name="angle"/>
                <Option value="square" type="QString" name="cap_style"/>
                <Option value="141,90,153,255,rgb:0.55294117647058827,0.35294117647058826,0.59999999999999998,1" type="QString" name="color"/>
                <Option value="1" type="QString" name="horizontal_anchor_point"/>
                <Option value="bevel" type="QString" name="joinstyle"/>
                <Option value="diamond" type="QString" name="name"/>
                <Option value="0,0" type="QString" name="offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="offset_unit"/>
                <Option value="101,64,109,255,rgb:0.396078431372549,0.25098039215686274,0.42745098039215684,1" type="QString" name="outline_color"/>
                <Option value="solid" type="QString" name="outline_style"/>
                <Option value="0.2" type="QString" name="outline_width"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="outline_width_map_unit_scale"/>
                <Option value="MM" type="QString" name="outline_width_unit"/>
                <Option value="diameter" type="QString" name="scale_method"/>
                <Option value="3" type="QString" name="size"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="size_map_unit_scale"/>
                <Option value="MM" type="QString" name="size_unit"/>
                <Option value="1" type="QString" name="vertical_anchor_point"/>
              </Option>
              <data_defined_properties>
                <Option type="Map">
                  <Option value="" type="QString" name="name"/>
                  <Option name="properties"/>
                  <Option value="collection" type="QString" name="type"/>
                </Option>
              </data_defined_properties>
            </layer>
          </symbol>
        </profileMarkerSymbol>
      </elevation>
      <userNotes value="&lt;!DOCTYPE HTML PUBLIC &quot;-//W3C//DTD HTML 4.0//EN&quot; &quot;http://www.w3.org/TR/REC-html40/strict.dtd&quot;>&#10;&lt;html>&lt;head>&lt;meta name=&quot;qrichtext&quot; content=&quot;1&quot; />&lt;style type=&quot;text/css&quot;>&#10;p, li { white-space: pre-wrap; }&#10;&lt;/style>&lt;/head>&lt;body style=&quot; font-family:'MS Shell Dlg 2'; font-size:10pt; font-weight:400; font-style:normal;&quot;>&#10;&lt;ul style=&quot;margin-top: 0px; margin-bottom: 0px; margin-left: 0px; margin-right: 0px; -qt-list-indent: 1;&quot;>&lt;li style=&quot; margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px;&quot;>Zur Anzeige von Videos und Fotos entsprechende Aktion auswählen&lt;/li>&#10;&lt;li style=&quot; margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px;&quot;>Zur Filterung der angezeigten Schäden entsprechende Aktion im Layer &amp;quot;Zustand_Haltungen_gesamt&amp;quot; auswählen&lt;/li>&lt;/ul>&#10;&lt;p style=&quot;-qt-paragraph-type:empty; margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px;&quot;>&lt;br />&lt;/p>&#10;&lt;p style=&quot; margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px;&quot;>&lt;a href=&quot;https://qkan.eu&quot;>&lt;span style=&quot; text-decoration: underline; color:#0000ff;&quot;>Zur QKan-Dokumentation&lt;/span>&lt;/a>&lt;/p>&lt;/body>&lt;/html>"/>
      <renderer-v2 forceraster="0" enableorderby="0" symbollevels="0" referencescale="-1" type="RuleRenderer">
        <rules key="{4c108ca8-1203-477a-9f48-96d4e381b74c}">
          <rule symbol="0" label="Zustandsklasse 0, starker Mangel, Gefahr im Verzug" filter="min(coalesce(ZD, ZB, ZS), coalesce(ZB, ZS, ZD), coalesce(ZS, ZD, ZB)) = 0 AND id = 1" key="{14f6fa52-828b-4173-9779-a734185c7d50}"/>
          <rule symbol="1" label="Zustandsklasse 1, starker Mangel" filter="min(coalesce(ZD, ZB, ZS), coalesce(ZB, ZS, ZD), coalesce(ZS, ZD, ZB)) = 1 AND id = 1" key="{6ac64b31-87c5-46df-b895-c8f9618ff645}"/>
          <rule symbol="2" label="Zustandsklasse 2, mittlerer Mangel" filter="min(coalesce(ZD, ZB, ZS), coalesce(ZB, ZS, ZD), coalesce(ZS, ZD, ZB)) = 2 AND id = 1" key="{9c39bafb-a521-44a9-a29e-0fb200ff73c2}"/>
          <rule symbol="3" label="Zustandsklasse 3, leichter Mangel" filter="min(coalesce(ZD, ZB, ZS), coalesce(ZB, ZS, ZD), coalesce(ZS, ZD, ZB)) = 3 AND id = 1" key="{dbe7c6f4-43a6-47c8-8dd3-f4d395b62016}"/>
          <rule symbol="4" label="Zustandsklasse 4, geringfügiger Mangel" filter="min(coalesce(ZD, ZB, ZS), coalesce(ZB, ZS, ZD), coalesce(ZS, ZD, ZB)) = 4 AND id = 1" key="{857733ab-acb9-405b-aa85-9270d8a95091}"/>
          <rule symbol="5" label="Zustandsklasse 5, kein Mangel" filter="min(coalesce(ZD, ZB, ZS), coalesce(ZB, ZS, ZD), coalesce(ZS, ZD, ZB)) = 5 AND id = 1" key="{a5aced04-09fd-409a-9f4b-ca71ca17d7bd}"/>
          <rule symbol="6" label="nicht ermittelt" filter="ELSE" key="{06fa0df9-3a60-4a3c-a72c-ca8f10d3ad45}"/>
        </rules>
        <symbols>
          <symbol force_rhr="0" is_animated="0" clip_to_extent="1" frame_rate="10" alpha="1" type="line" name="0">
            <data_defined_properties>
              <Option type="Map">
                <Option value="" type="QString" name="name"/>
                <Option name="properties"/>
                <Option value="collection" type="QString" name="type"/>
              </Option>
            </data_defined_properties>
            <layer class="SimpleLine" id="{245e6f83-80b7-42b7-9384-e06fe823336e}" locked="0" pass="0" enabled="1">
              <Option type="Map">
                <Option value="0" type="QString" name="align_dash_pattern"/>
                <Option value="square" type="QString" name="capstyle"/>
                <Option value="5;2" type="QString" name="customdash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="customdash_map_unit_scale"/>
                <Option value="MM" type="QString" name="customdash_unit"/>
                <Option value="0" type="QString" name="dash_pattern_offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="dash_pattern_offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="dash_pattern_offset_unit"/>
                <Option value="0" type="QString" name="draw_inside_polygon"/>
                <Option value="bevel" type="QString" name="joinstyle"/>
                <Option value="227,26,28,255,rgb:0.8901960784313725,0.10196078431372549,0.10980392156862745,1" type="QString" name="line_color"/>
                <Option value="solid" type="QString" name="line_style"/>
                <Option value="0.5" type="QString" name="line_width"/>
                <Option value="MM" type="QString" name="line_width_unit"/>
                <Option value="0" type="QString" name="offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="offset_unit"/>
                <Option value="0" type="QString" name="ring_filter"/>
                <Option value="0" type="QString" name="trim_distance_end"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_end_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_end_unit"/>
                <Option value="0" type="QString" name="trim_distance_start"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_start_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_start_unit"/>
                <Option value="0" type="QString" name="tweak_dash_pattern_on_corners"/>
                <Option value="0" type="QString" name="use_custom_dash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="width_map_unit_scale"/>
              </Option>
              <data_defined_properties>
                <Option type="Map">
                  <Option value="" type="QString" name="name"/>
                  <Option name="properties"/>
                  <Option value="collection" type="QString" name="type"/>
                </Option>
              </data_defined_properties>
            </layer>
          </symbol>
          <symbol force_rhr="0" is_animated="0" clip_to_extent="1" frame_rate="10" alpha="1" type="line" name="1">
            <data_defined_properties>
              <Option type="Map">
                <Option value="" type="QString" name="name"/>
                <Option name="properties"/>
                <Option value="collection" type="QString" name="type"/>
              </Option>
            </data_defined_properties>
            <layer class="SimpleLine" id="{84107462-fa4d-473f-9648-318f4f22ecf8}" locked="0" pass="0" enabled="1">
              <Option type="Map">
                <Option value="0" type="QString" name="align_dash_pattern"/>
                <Option value="square" type="QString" name="capstyle"/>
                <Option value="5;2" type="QString" name="customdash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="customdash_map_unit_scale"/>
                <Option value="MM" type="QString" name="customdash_unit"/>
                <Option value="0" type="QString" name="dash_pattern_offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="dash_pattern_offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="dash_pattern_offset_unit"/>
                <Option value="0" type="QString" name="draw_inside_polygon"/>
                <Option value="bevel" type="QString" name="joinstyle"/>
                <Option value="255,127,0,255,rgb:1,0.49803921568627452,0,1" type="QString" name="line_color"/>
                <Option value="solid" type="QString" name="line_style"/>
                <Option value="0.5" type="QString" name="line_width"/>
                <Option value="MM" type="QString" name="line_width_unit"/>
                <Option value="0" type="QString" name="offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="offset_unit"/>
                <Option value="0" type="QString" name="ring_filter"/>
                <Option value="0" type="QString" name="trim_distance_end"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_end_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_end_unit"/>
                <Option value="0" type="QString" name="trim_distance_start"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_start_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_start_unit"/>
                <Option value="0" type="QString" name="tweak_dash_pattern_on_corners"/>
                <Option value="0" type="QString" name="use_custom_dash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="width_map_unit_scale"/>
              </Option>
              <data_defined_properties>
                <Option type="Map">
                  <Option value="" type="QString" name="name"/>
                  <Option name="properties"/>
                  <Option value="collection" type="QString" name="type"/>
                </Option>
              </data_defined_properties>
            </layer>
          </symbol>
          <symbol force_rhr="0" is_animated="0" clip_to_extent="1" frame_rate="10" alpha="1" type="line" name="2">
            <data_defined_properties>
              <Option type="Map">
                <Option value="" type="QString" name="name"/>
                <Option name="properties"/>
                <Option value="collection" type="QString" name="type"/>
              </Option>
            </data_defined_properties>
            <layer class="SimpleLine" id="{0119794a-f2f7-42b7-816b-501835243d88}" locked="0" pass="0" enabled="1">
              <Option type="Map">
                <Option value="0" type="QString" name="align_dash_pattern"/>
                <Option value="square" type="QString" name="capstyle"/>
                <Option value="5;2" type="QString" name="customdash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="customdash_map_unit_scale"/>
                <Option value="MM" type="QString" name="customdash_unit"/>
                <Option value="0" type="QString" name="dash_pattern_offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="dash_pattern_offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="dash_pattern_offset_unit"/>
                <Option value="0" type="QString" name="draw_inside_polygon"/>
                <Option value="bevel" type="QString" name="joinstyle"/>
                <Option value="255,255,0,255,rgb:1,1,0,1" type="QString" name="line_color"/>
                <Option value="solid" type="QString" name="line_style"/>
                <Option value="0.5" type="QString" name="line_width"/>
                <Option value="MM" type="QString" name="line_width_unit"/>
                <Option value="0" type="QString" name="offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="offset_unit"/>
                <Option value="0" type="QString" name="ring_filter"/>
                <Option value="0" type="QString" name="trim_distance_end"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_end_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_end_unit"/>
                <Option value="0" type="QString" name="trim_distance_start"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_start_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_start_unit"/>
                <Option value="0" type="QString" name="tweak_dash_pattern_on_corners"/>
                <Option value="0" type="QString" name="use_custom_dash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="width_map_unit_scale"/>
              </Option>
              <data_defined_properties>
                <Option type="Map">
                  <Option value="" type="QString" name="name"/>
                  <Option name="properties"/>
                  <Option value="collection" type="QString" name="type"/>
                </Option>
              </data_defined_properties>
            </layer>
          </symbol>
          <symbol force_rhr="0" is_animated="0" clip_to_extent="1" frame_rate="10" alpha="1" type="line" name="3">
            <data_defined_properties>
              <Option type="Map">
                <Option value="" type="QString" name="name"/>
                <Option name="properties"/>
                <Option value="collection" type="QString" name="type"/>
              </Option>
            </data_defined_properties>
            <layer class="SimpleLine" id="{73a8bec0-9e53-4f8b-9213-122fdb52a4d6}" locked="0" pass="0" enabled="1">
              <Option type="Map">
                <Option value="0" type="QString" name="align_dash_pattern"/>
                <Option value="square" type="QString" name="capstyle"/>
                <Option value="5;2" type="QString" name="customdash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="customdash_map_unit_scale"/>
                <Option value="MM" type="QString" name="customdash_unit"/>
                <Option value="0" type="QString" name="dash_pattern_offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="dash_pattern_offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="dash_pattern_offset_unit"/>
                <Option value="0" type="QString" name="draw_inside_polygon"/>
                <Option value="bevel" type="QString" name="joinstyle"/>
                <Option value="143,207,79,255,rgb:0.5607843137254902,0.81176470588235294,0.30980392156862746,1" type="QString" name="line_color"/>
                <Option value="solid" type="QString" name="line_style"/>
                <Option value="0.5" type="QString" name="line_width"/>
                <Option value="MM" type="QString" name="line_width_unit"/>
                <Option value="0" type="QString" name="offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="offset_unit"/>
                <Option value="0" type="QString" name="ring_filter"/>
                <Option value="0" type="QString" name="trim_distance_end"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_end_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_end_unit"/>
                <Option value="0" type="QString" name="trim_distance_start"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_start_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_start_unit"/>
                <Option value="0" type="QString" name="tweak_dash_pattern_on_corners"/>
                <Option value="0" type="QString" name="use_custom_dash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="width_map_unit_scale"/>
              </Option>
              <data_defined_properties>
                <Option type="Map">
                  <Option value="" type="QString" name="name"/>
                  <Option name="properties"/>
                  <Option value="collection" type="QString" name="type"/>
                </Option>
              </data_defined_properties>
            </layer>
          </symbol>
          <symbol force_rhr="0" is_animated="0" clip_to_extent="1" frame_rate="10" alpha="1" type="line" name="4">
            <data_defined_properties>
              <Option type="Map">
                <Option value="" type="QString" name="name"/>
                <Option name="properties"/>
                <Option value="collection" type="QString" name="type"/>
              </Option>
            </data_defined_properties>
            <layer class="SimpleLine" id="{106f887b-82c4-4154-b196-1b30c207719d}" locked="0" pass="0" enabled="1">
              <Option type="Map">
                <Option value="0" type="QString" name="align_dash_pattern"/>
                <Option value="square" type="QString" name="capstyle"/>
                <Option value="5;2" type="QString" name="customdash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="customdash_map_unit_scale"/>
                <Option value="MM" type="QString" name="customdash_unit"/>
                <Option value="0" type="QString" name="dash_pattern_offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="dash_pattern_offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="dash_pattern_offset_unit"/>
                <Option value="0" type="QString" name="draw_inside_polygon"/>
                <Option value="bevel" type="QString" name="joinstyle"/>
                <Option value="0,175,79,255,rgb:0,0.68627450980392157,0.30980392156862746,1" type="QString" name="line_color"/>
                <Option value="solid" type="QString" name="line_style"/>
                <Option value="0.5" type="QString" name="line_width"/>
                <Option value="MM" type="QString" name="line_width_unit"/>
                <Option value="0" type="QString" name="offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="offset_unit"/>
                <Option value="0" type="QString" name="ring_filter"/>
                <Option value="0" type="QString" name="trim_distance_end"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_end_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_end_unit"/>
                <Option value="0" type="QString" name="trim_distance_start"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_start_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_start_unit"/>
                <Option value="0" type="QString" name="tweak_dash_pattern_on_corners"/>
                <Option value="0" type="QString" name="use_custom_dash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="width_map_unit_scale"/>
              </Option>
              <data_defined_properties>
                <Option type="Map">
                  <Option value="" type="QString" name="name"/>
                  <Option name="properties"/>
                  <Option value="collection" type="QString" name="type"/>
                </Option>
              </data_defined_properties>
            </layer>
          </symbol>
          <symbol force_rhr="0" is_animated="0" clip_to_extent="1" frame_rate="10" alpha="1" type="line" name="5">
            <data_defined_properties>
              <Option type="Map">
                <Option value="" type="QString" name="name"/>
                <Option name="properties"/>
                <Option value="collection" type="QString" name="type"/>
              </Option>
            </data_defined_properties>
            <layer class="SimpleLine" id="{e5d5fee1-f5a6-4104-ade3-2562d00035e4}" locked="0" pass="0" enabled="1">
              <Option type="Map">
                <Option value="0" type="QString" name="align_dash_pattern"/>
                <Option value="square" type="QString" name="capstyle"/>
                <Option value="5;2" type="QString" name="customdash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="customdash_map_unit_scale"/>
                <Option value="MM" type="QString" name="customdash_unit"/>
                <Option value="0" type="QString" name="dash_pattern_offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="dash_pattern_offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="dash_pattern_offset_unit"/>
                <Option value="0" type="QString" name="draw_inside_polygon"/>
                <Option value="bevel" type="QString" name="joinstyle"/>
                <Option value="0,127,255,255,rgb:0,0.49803921568627452,1,1" type="QString" name="line_color"/>
                <Option value="solid" type="QString" name="line_style"/>
                <Option value="0.5" type="QString" name="line_width"/>
                <Option value="MM" type="QString" name="line_width_unit"/>
                <Option value="0" type="QString" name="offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="offset_unit"/>
                <Option value="0" type="QString" name="ring_filter"/>
                <Option value="0" type="QString" name="trim_distance_end"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_end_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_end_unit"/>
                <Option value="0" type="QString" name="trim_distance_start"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_start_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_start_unit"/>
                <Option value="0" type="QString" name="tweak_dash_pattern_on_corners"/>
                <Option value="0" type="QString" name="use_custom_dash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="width_map_unit_scale"/>
              </Option>
              <data_defined_properties>
                <Option type="Map">
                  <Option value="" type="QString" name="name"/>
                  <Option name="properties"/>
                  <Option value="collection" type="QString" name="type"/>
                </Option>
              </data_defined_properties>
            </layer>
          </symbol>
          <symbol force_rhr="0" is_animated="0" clip_to_extent="1" frame_rate="10" alpha="1" type="line" name="6">
            <data_defined_properties>
              <Option type="Map">
                <Option value="" type="QString" name="name"/>
                <Option name="properties"/>
                <Option value="collection" type="QString" name="type"/>
              </Option>
            </data_defined_properties>
            <layer class="SimpleLine" id="{164613c4-cfeb-4da9-a3c6-a818124797c7}" locked="0" pass="0" enabled="1">
              <Option type="Map">
                <Option value="0" type="QString" name="align_dash_pattern"/>
                <Option value="square" type="QString" name="capstyle"/>
                <Option value="5;2" type="QString" name="customdash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="customdash_map_unit_scale"/>
                <Option value="MM" type="QString" name="customdash_unit"/>
                <Option value="0" type="QString" name="dash_pattern_offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="dash_pattern_offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="dash_pattern_offset_unit"/>
                <Option value="0" type="QString" name="draw_inside_polygon"/>
                <Option value="bevel" type="QString" name="joinstyle"/>
                <Option value="199,199,199,255,rgb:0.7803921568627451,0.7803921568627451,0.7803921568627451,1" type="QString" name="line_color"/>
                <Option value="solid" type="QString" name="line_style"/>
                <Option value="0.26" type="QString" name="line_width"/>
                <Option value="MM" type="QString" name="line_width_unit"/>
                <Option value="0" type="QString" name="offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="offset_unit"/>
                <Option value="0" type="QString" name="ring_filter"/>
                <Option value="0" type="QString" name="trim_distance_end"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_end_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_end_unit"/>
                <Option value="0" type="QString" name="trim_distance_start"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_start_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_start_unit"/>
                <Option value="0" type="QString" name="tweak_dash_pattern_on_corners"/>
                <Option value="0" type="QString" name="use_custom_dash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="width_map_unit_scale"/>
              </Option>
              <data_defined_properties>
                <Option type="Map">
                  <Option value="" type="QString" name="name"/>
                  <Option name="properties"/>
                  <Option value="collection" type="QString" name="type"/>
                </Option>
              </data_defined_properties>
            </layer>
          </symbol>
        </symbols>
        <data-defined-properties>
          <Option type="Map">
            <Option value="" type="QString" name="name"/>
            <Option name="properties"/>
            <Option value="collection" type="QString" name="type"/>
          </Option>
        </data-defined-properties>
      </renderer-v2>
      <selection mode="Default">
        <selectionColor invalid="1"/>
        <selectionSymbol>
          <symbol force_rhr="0" is_animated="0" clip_to_extent="1" frame_rate="10" alpha="1" type="line" name="">
            <data_defined_properties>
              <Option type="Map">
                <Option value="" type="QString" name="name"/>
                <Option name="properties"/>
                <Option value="collection" type="QString" name="type"/>
              </Option>
            </data_defined_properties>
            <layer class="SimpleLine" id="{c552be50-ef14-4d54-beb7-162f44d20839}" locked="0" pass="0" enabled="1">
              <Option type="Map">
                <Option value="0" type="QString" name="align_dash_pattern"/>
                <Option value="square" type="QString" name="capstyle"/>
                <Option value="5;2" type="QString" name="customdash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="customdash_map_unit_scale"/>
                <Option value="MM" type="QString" name="customdash_unit"/>
                <Option value="0" type="QString" name="dash_pattern_offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="dash_pattern_offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="dash_pattern_offset_unit"/>
                <Option value="0" type="QString" name="draw_inside_polygon"/>
                <Option value="bevel" type="QString" name="joinstyle"/>
                <Option value="35,35,35,255,rgb:0.13725490196078433,0.13725490196078433,0.13725490196078433,1" type="QString" name="line_color"/>
                <Option value="solid" type="QString" name="line_style"/>
                <Option value="0.26" type="QString" name="line_width"/>
                <Option value="MM" type="QString" name="line_width_unit"/>
                <Option value="0" type="QString" name="offset"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="offset_map_unit_scale"/>
                <Option value="MM" type="QString" name="offset_unit"/>
                <Option value="0" type="QString" name="ring_filter"/>
                <Option value="0" type="QString" name="trim_distance_end"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_end_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_end_unit"/>
                <Option value="0" type="QString" name="trim_distance_start"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_start_map_unit_scale"/>
                <Option value="MM" type="QString" name="trim_distance_start_unit"/>
                <Option value="0" type="QString" name="tweak_dash_pattern_on_corners"/>
                <Option value="0" type="QString" name="use_custom_dash"/>
                <Option value="3x:0,0,0,0,0,0" type="QString" name="width_map_unit_scale"/>
              </Option>
              <data_defined_properties>
                <Option type="Map">
                  <Option value="" type="QString" name="name"/>
                  <Option name="properties"/>
                  <Option value="collection" type="QString" name="type"/>
                </Option>
              </data_defined_properties>
            </layer>
          </symbol>
        </selectionSymbol>
      </selection>
      <labeling type="simple">
        <settings calloutType="simple">
          <text-style forcedItalic="0" fontSizeMapUnitScale="3x:0,0,0,0,0,0" fontStrikeout="0" isExpression="1" previewBkgrdColor="255,255,255,255,rgb:1,1,1,1" tabStopDistanceUnit="Point" tabStopDistanceMapUnitScale="3x:0,0,0,0,0,0" allowHtml="0" fontWordSpacing="0" fontSizeUnit="RenderMetersInMapUnits" capitalization="0" fontUnderline="0" fontSize="0.25" textOrientation="horizontal" fieldName="kuerzel+ ' ' + left(coalesce(charakt1, ' ') + ' ', 1) + ' ' + left(coalesce(charakt2, ' ') + ' ', 1) + ' - '+ format_number( station , 2)" textColor="0,0,0,255,rgb:0,0,0,1" forcedBold="0" textOpacity="1" useSubstitutions="0" legendString="Aa" stretchFactor="100" tabStopDistance="80" fontKerning="1" namedStyle="Standard" multilineHeight="1" fontFamily="Arial" fontWeight="50" fontLetterSpacing="0" multilineHeightUnit="Percentage" fontItalic="0" blendMode="0">
            <families/>
            <text-buffer bufferSizeUnits="MM" bufferColor="255,255,255,255,rgb:1,1,1,1" bufferJoinStyle="128" bufferDraw="0" bufferSize="1" bufferOpacity="1" bufferBlendMode="0" bufferSizeMapUnitScale="3x:0,0,0,0,0,0" bufferNoFill="1"/>
            <text-mask maskSizeUnits="MM" maskedSymbolLayers="" maskSize2="0.5" maskSizeMapUnitScale="3x:0,0,0,0,0,0" maskSize="0.5" maskEnabled="0" maskType="0" maskJoinStyle="128" maskOpacity="1"/>
            <background shapeBlendMode="0" shapeRadiiX="0" shapeType="0" shapeSVGFile="" shapeOffsetUnit="MM" shapeBorderColor="128,128,128,255,rgb:0.50196078431372548,0.50196078431372548,0.50196078431372548,1" shapeRotation="0" shapeSizeUnit="RenderMetersInMapUnits" shapeDraw="1" shapeRotationType="0" shapeBorderWidthUnit="MM" shapeRadiiMapUnitScale="3x:0,0,0,0,0,0" shapeRadiiY="0" shapeOpacity="1" shapeOffsetY="0" shapeOffsetX="0" shapeSizeX="0.29999999999999999" shapeBorderWidth="0" shapeBorderWidthMapUnitScale="3x:0,0,0,0,0,0" shapeSizeY="0.01" shapeSizeMapUnitScale="3x:0,0,0,0,0,0" shapeFillColor="255,255,255,255,rgb:1,1,1,1" shapeJoinStyle="64" shapeSizeType="0" shapeRadiiUnit="MM" shapeOffsetMapUnitScale="3x:0,0,0,0,0,0">
              <symbol force_rhr="0" is_animated="0" clip_to_extent="1" frame_rate="10" alpha="1" type="marker" name="markerSymbol">
                <data_defined_properties>
                  <Option type="Map">
                    <Option value="" type="QString" name="name"/>
                    <Option name="properties"/>
                    <Option value="collection" type="QString" name="type"/>
                  </Option>
                </data_defined_properties>
                <layer class="SimpleMarker" id="" locked="0" pass="0" enabled="1">
                  <Option type="Map">
                    <Option value="0" type="QString" name="angle"/>
                    <Option value="square" type="QString" name="cap_style"/>
                    <Option value="164,113,88,255,rgb:0.64313725490196083,0.44313725490196076,0.34509803921568627,1" type="QString" name="color"/>
                    <Option value="1" type="QString" name="horizontal_anchor_point"/>
                    <Option value="bevel" type="QString" name="joinstyle"/>
                    <Option value="circle" type="QString" name="name"/>
                    <Option value="0,0" type="QString" name="offset"/>
                    <Option value="3x:0,0,0,0,0,0" type="QString" name="offset_map_unit_scale"/>
                    <Option value="MM" type="QString" name="offset_unit"/>
                    <Option value="35,35,35,255,rgb:0.13725490196078433,0.13725490196078433,0.13725490196078433,1" type="QString" name="outline_color"/>
                    <Option value="solid" type="QString" name="outline_style"/>
                    <Option value="0" type="QString" name="outline_width"/>
                    <Option value="3x:0,0,0,0,0,0" type="QString" name="outline_width_map_unit_scale"/>
                    <Option value="MM" type="QString" name="outline_width_unit"/>
                    <Option value="diameter" type="QString" name="scale_method"/>
                    <Option value="2" type="QString" name="size"/>
                    <Option value="3x:0,0,0,0,0,0" type="QString" name="size_map_unit_scale"/>
                    <Option value="MM" type="QString" name="size_unit"/>
                    <Option value="1" type="QString" name="vertical_anchor_point"/>
                  </Option>
                  <data_defined_properties>
                    <Option type="Map">
                      <Option value="" type="QString" name="name"/>
                      <Option name="properties"/>
                      <Option value="collection" type="QString" name="type"/>
                    </Option>
                  </data_defined_properties>
                </layer>
              </symbol>
              <symbol force_rhr="0" is_animated="0" clip_to_extent="1" frame_rate="10" alpha="1" type="fill" name="fillSymbol">
                <data_defined_properties>
                  <Option type="Map">
                    <Option value="" type="QString" name="name"/>
                    <Option name="properties"/>
                    <Option value="collection" type="QString" name="type"/>
                  </Option>
                </data_defined_properties>
                <layer class="SimpleFill" id="" locked="0" pass="0" enabled="1">
                  <Option type="Map">
                    <Option value="3x:0,0,0,0,0,0" type="QString" name="border_width_map_unit_scale"/>
                    <Option value="255,255,255,255,rgb:1,1,1,1" type="QString" name="color"/>
                    <Option value="bevel" type="QString" name="joinstyle"/>
                    <Option value="0,0" type="QString" name="offset"/>
                    <Option value="3x:0,0,0,0,0,0" type="QString" name="offset_map_unit_scale"/>
                    <Option value="MM" type="QString" name="offset_unit"/>
                    <Option value="128,128,128,255,rgb:0.50196078431372548,0.50196078431372548,0.50196078431372548,1" type="QString" name="outline_color"/>
                    <Option value="no" type="QString" name="outline_style"/>
                    <Option value="0" type="QString" name="outline_width"/>
                    <Option value="MM" type="QString" name="outline_width_unit"/>
                    <Option value="solid" type="QString" name="style"/>
                  </Option>
                  <data_defined_properties>
                    <Option type="Map">
                      <Option value="" type="QString" name="name"/>
                      <Option name="properties"/>
                      <Option value="collection" type="QString" name="type"/>
                    </Option>
                  </data_defined_properties>
                </layer>
              </symbol>
            </background>
            <shadow shadowDraw="0" shadowOffsetUnit="MM" shadowOffsetGlobal="1" shadowOpacity="0" shadowUnder="0" shadowOffsetMapUnitScale="3x:0,0,0,0,0,0" shadowRadiusMapUnitScale="3x:0,0,0,0,0,0" shadowColor="0,0,0,255,rgb:0,0,0,1" shadowRadius="0" shadowBlendMode="6" shadowOffsetAngle="135" shadowOffsetDist="1" shadowRadiusUnit="MM" shadowScale="100" shadowRadiusAlphaOnly="0"/>
            <dd_properties>
              <Option type="Map">
                <Option value="" type="QString" name="name"/>
                <Option name="properties"/>
                <Option value="collection" type="QString" name="type"/>
              </Option>
            </dd_properties>
            <substitutions/>
          </text-style>
          <text-format addDirectionSymbol="0" multilineAlign="0" plussign="0" rightDirectionSymbol=">" autoWrapLength="0" useMaxLineLengthForAutoWrap="1" wrapChar="" reverseDirectionSymbol="0" placeDirectionSymbol="0" leftDirectionSymbol="&lt;" decimals="3" formatNumbers="0"/>
          <placement overrunDistanceUnit="MM" quadOffset="4" lineAnchorType="1" labelOffsetMapUnitScale="3x:0,0,0,0,0,0" centroidInside="0" maxCurvedCharAngleOut="-25" lineAnchorPercent="1" geometryGeneratorEnabled="0" rotationAngle="0" maximumDistanceMapUnitScale="3x:0,0,0,0,0,0" prioritization="PreferCloser" xOffset="0" offsetUnits="MM" predefinedPositionOrder="TR,TL,BR,BL,R,L,TSR,BSR" lineAnchorTextPoint="CenterOfText" yOffset="0" repeatDistanceMapUnitScale="3x:0,0,0,0,0,0" maximumDistance="0" overrunDistance="0" geometryGenerator="" lineAnchorClipping="1" dist="0" preserveRotation="1" overlapHandling="PreventOverlap" maxCurvedCharAngleIn="25" distUnits="MM" rotationUnit="AngleDegrees" geometryGeneratorType="PointGeometry" repeatDistance="0" allowDegraded="0" centroidWhole="0" priority="5" polygonPlacementFlags="2" offsetType="0" overrunDistanceMapUnitScale="3x:0,0,0,0,0,0" layerType="LineGeometry" placementFlags="9" placement="2" maximumDistanceUnit="MM" fitInPolygonOnly="0" repeatDistanceUnits="MM" distMapUnitScale="3x:0,0,0,0,0,0"/>
          <rendering obstacle="0" mergeLines="0" scaleMin="1" upsidedownLabels="0" scaleMax="2500" labelPerPart="0" limitNumLabels="0" scaleVisibility="1" drawLabels="1" obstacleType="1" obstacleFactor="1" fontMaxPixelSize="10000" maxNumLabels="2000" fontMinPixelSize="3" minFeatureSize="0" zIndex="0" fontLimitPixelSize="0" unplacedVisibility="0"/>
          <dd_properties>
            <Option type="Map">
              <Option value="" type="QString" name="name"/>
              <Option type="Map" name="properties">
                <Option type="Map" name="Color">
                  <Option value="true" type="bool" name="active"/>
                  <Option value="CASE &#13;&#10;WHEN min(coalesce(ZD, ZB, ZS), coalesce(ZB, ZS, ZD), coalesce(ZS, ZD, ZB)) = 0 THEN '#FF0000'&#13;&#10;WHEN min(coalesce(ZD, ZB, ZS), coalesce(ZB, ZS, ZD), coalesce(ZS, ZD, ZB)) = 1 THEN '#FF7F00'&#13;&#10;WHEN min(coalesce(ZD, ZB, ZS), coalesce(ZB, ZS, ZD), coalesce(ZS, ZD, ZB)) = 2 THEN '#FFFF00'&#13;&#10;WHEN min(coalesce(ZD, ZB, ZS), coalesce(ZB, ZS, ZD), coalesce(ZS, ZD, ZB)) = 3 THEN '#8FCF4F'&#13;&#10;WHEN min(coalesce(ZD, ZB, ZS), coalesce(ZB, ZS, ZD), coalesce(ZS, ZD, ZB)) = 4 THEN '#00AF4F'&#13;&#10;WHEN min(coalesce(ZD, ZB, ZS), coalesce(ZB, ZS, ZD), coalesce(ZS, ZD, ZB)) = 5 THEN '#0000FF'END" type="QString" name="expression"/>
                  <Option value="3" type="int" name="type"/>
                </Option>
              </Option>
              <Option value="collection" type="QString" name="type"/>
            </Option>
          </dd_properties>
          <callout type="simple">
            <Option type="Map">
              <Option value="pole_of_inaccessibility" type="QString" name="anchorPoint"/>
              <Option value="0" type="int" name="blendMode"/>
              <Option type="Map" name="ddProperties">
                <Option value="" type="QString" name="name"/>
                <Option name="properties"/>
                <Option value="collection" type="QString" name="type"/>
              </Option>
              <Option value="false" type="bool" name="drawToAllParts"/>
              <Option value="0" type="QString" name="enabled"/>
              <Option value="point_on_exterior" type="QString" name="labelAnchorPoint"/>
              <Option value="&lt;symbol force_rhr=&quot;0&quot; is_animated=&quot;0&quot; clip_to_extent=&quot;1&quot; frame_rate=&quot;10&quot; alpha=&quot;1&quot; type=&quot;line&quot; name=&quot;symbol&quot;>&lt;data_defined_properties>&lt;Option type=&quot;Map&quot;>&lt;Option value=&quot;&quot; type=&quot;QString&quot; name=&quot;name&quot;/>&lt;Option name=&quot;properties&quot;/>&lt;Option value=&quot;collection&quot; type=&quot;QString&quot; name=&quot;type&quot;/>&lt;/Option>&lt;/data_defined_properties>&lt;layer class=&quot;SimpleLine&quot; id=&quot;{20eb5431-1649-4346-b675-b2e3a5251cf8}&quot; locked=&quot;0&quot; pass=&quot;0&quot; enabled=&quot;1&quot;>&lt;Option type=&quot;Map&quot;>&lt;Option value=&quot;0&quot; type=&quot;QString&quot; name=&quot;align_dash_pattern&quot;/>&lt;Option value=&quot;square&quot; type=&quot;QString&quot; name=&quot;capstyle&quot;/>&lt;Option value=&quot;5;2&quot; type=&quot;QString&quot; name=&quot;customdash&quot;/>&lt;Option value=&quot;3x:0,0,0,0,0,0&quot; type=&quot;QString&quot; name=&quot;customdash_map_unit_scale&quot;/>&lt;Option value=&quot;MM&quot; type=&quot;QString&quot; name=&quot;customdash_unit&quot;/>&lt;Option value=&quot;0&quot; type=&quot;QString&quot; name=&quot;dash_pattern_offset&quot;/>&lt;Option value=&quot;3x:0,0,0,0,0,0&quot; type=&quot;QString&quot; name=&quot;dash_pattern_offset_map_unit_scale&quot;/>&lt;Option value=&quot;MM&quot; type=&quot;QString&quot; name=&quot;dash_pattern_offset_unit&quot;/>&lt;Option value=&quot;0&quot; type=&quot;QString&quot; name=&quot;draw_inside_polygon&quot;/>&lt;Option value=&quot;bevel&quot; type=&quot;QString&quot; name=&quot;joinstyle&quot;/>&lt;Option value=&quot;60,60,60,255,rgb:0.23529411764705882,0.23529411764705882,0.23529411764705882,1&quot; type=&quot;QString&quot; name=&quot;line_color&quot;/>&lt;Option value=&quot;solid&quot; type=&quot;QString&quot; name=&quot;line_style&quot;/>&lt;Option value=&quot;0.3&quot; type=&quot;QString&quot; name=&quot;line_width&quot;/>&lt;Option value=&quot;MM&quot; type=&quot;QString&quot; name=&quot;line_width_unit&quot;/>&lt;Option value=&quot;0&quot; type=&quot;QString&quot; name=&quot;offset&quot;/>&lt;Option value=&quot;3x:0,0,0,0,0,0&quot; type=&quot;QString&quot; name=&quot;offset_map_unit_scale&quot;/>&lt;Option value=&quot;MM&quot; type=&quot;QString&quot; name=&quot;offset_unit&quot;/>&lt;Option value=&quot;0&quot; type=&quot;QString&quot; name=&quot;ring_filter&quot;/>&lt;Option value=&quot;0&quot; type=&quot;QString&quot; name=&quot;trim_distance_end&quot;/>&lt;Option value=&quot;3x:0,0,0,0,0,0&quot; type=&quot;QString&quot; name=&quot;trim_distance_end_map_unit_scale&quot;/>&lt;Option value=&quot;MM&quot; type=&quot;QString&quot; name=&quot;trim_distance_end_unit&quot;/>&lt;Option value=&quot;0&quot; type=&quot;QString&quot; name=&quot;trim_distance_start&quot;/>&lt;Option value=&quot;3x:0,0,0,0,0,0&quot; type=&quot;QString&quot; name=&quot;trim_distance_start_map_unit_scale&quot;/>&lt;Option value=&quot;MM&quot; type=&quot;QString&quot; name=&quot;trim_distance_start_unit&quot;/>&lt;Option value=&quot;0&quot; type=&quot;QString&quot; name=&quot;tweak_dash_pattern_on_corners&quot;/>&lt;Option value=&quot;0&quot; type=&quot;QString&quot; name=&quot;use_custom_dash&quot;/>&lt;Option value=&quot;3x:0,0,0,0,0,0&quot; type=&quot;QString&quot; name=&quot;width_map_unit_scale&quot;/>&lt;/Option>&lt;data_defined_properties>&lt;Option type=&quot;Map&quot;>&lt;Option value=&quot;&quot; type=&quot;QString&quot; name=&quot;name&quot;/>&lt;Option name=&quot;properties&quot;/>&lt;Option value=&quot;collection&quot; type=&quot;QString&quot; name=&quot;type&quot;/>&lt;/Option>&lt;/data_defined_properties>&lt;/layer>&lt;/symbol>" type="QString" name="lineSymbol"/>
              <Option value="0" type="double" name="minLength"/>
              <Option value="3x:0,0,0,0,0,0" type="QString" name="minLengthMapUnitScale"/>
              <Option value="MM" type="QString" name="minLengthUnit"/>
              <Option value="0" type="double" name="offsetFromAnchor"/>
              <Option value="3x:0,0,0,0,0,0" type="QString" name="offsetFromAnchorMapUnitScale"/>
              <Option value="MM" type="QString" name="offsetFromAnchorUnit"/>
              <Option value="0" type="double" name="offsetFromLabel"/>
              <Option value="3x:0,0,0,0,0,0" type="QString" name="offsetFromLabelMapUnitScale"/>
              <Option value="MM" type="QString" name="offsetFromLabelUnit"/>
            </Option>
          </callout>
        </settings>
      </labeling>
      <customproperties>
        <Option type="Map">
          <Option value="copy" type="QString" name="QFieldSync/action"/>
          <Option value="{}" type="QString" name="QFieldSync/attachment_accepted_types"/>
          <Option value="{}" type="QString" name="QFieldSync/attachment_naming"/>
          <Option value="" type="QString" name="QFieldSync/attribute_editing_locked_expression"/>
          <Option value="offline" type="QString" name="QFieldSync/cloud_action"/>
          <Option value="" type="QString" name="QFieldSync/feature_addition_locked_expression"/>
          <Option value="" type="QString" name="QFieldSync/feature_deletion_locked_expression"/>
          <Option value="" type="QString" name="QFieldSync/geometry_editing_locked_expression"/>
          <Option value="{}" type="QString" name="QFieldSync/photo_naming"/>
          <Option value="{}" type="QString" name="QFieldSync/relationship_maximum_visible"/>
          <Option value="30" type="int" name="QFieldSync/tracking_distance_requirement_minimum_meters"/>
          <Option value="1" type="int" name="QFieldSync/tracking_erroneous_distance_safeguard_maximum_meters"/>
          <Option value="0" type="int" name="QFieldSync/tracking_measurement_type"/>
          <Option value="30" type="int" name="QFieldSync/tracking_time_requirement_interval_seconds"/>
          <Option value="0" type="int" name="QFieldSync/value_map_button_interface_threshold"/>
          <Option type="List" name="dualview/previewExpressions">
            <Option value="format_date( untersuchtag, 'dd.MM.yyyy: ') || langtext" type="QString"/>
            <Option value="&quot;film_dateiname&quot;" type="QString"/>
          </Option>
          <Option value="0" type="int" name="embeddedWidgets/count"/>
          <Option value="&lt;!DOCTYPE HTML PUBLIC &quot;-//W3C//DTD HTML 4.0//EN&quot; &quot;http://www.w3.org/TR/REC-html40/strict.dtd&quot;>&#10;&lt;html>&lt;head>&lt;meta name=&quot;qrichtext&quot; content=&quot;1&quot; />&lt;style type=&quot;text/css&quot;>&#10;p, li { white-space: pre-wrap; }&#10;&lt;/style>&lt;/head>&lt;body style=&quot; font-family:'MS Shell Dlg 2'; font-size:10pt; font-weight:400; font-style:normal;&quot;>&#10;&lt;ul style=&quot;margin-top: 0px; margin-bottom: 0px; margin-left: 0px; margin-right: 0px; -qt-list-indent: 1;&quot;>&lt;li style=&quot; margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px;&quot;>Zur Anzeige von Videos und Fotos entsprechende Aktion auswählen&lt;/li>&#10;&lt;li style=&quot; margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px;&quot;>Zur Filterung der angezeigten Schäden entsprechende Aktion im Layer &amp;quot;Zustand_Haltungen_gesamt&amp;quot; auswählen&lt;/li>&lt;/ul>&#10;&lt;p style=&quot;-qt-paragraph-type:empty; margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px;&quot;>&lt;br />&lt;/p>&#10;&lt;p style=&quot; margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px;&quot;>&lt;a href=&quot;https://qkan.eu&quot;>&lt;span style=&quot; text-decoration: underline; color:#0000ff;&quot;>Zur QKan-Dokumentation&lt;/span>&lt;/a>&lt;/p>&lt;/body>&lt;/html>" type="QString" name="userNotes"/>
          <Option name="variableNames"/>
          <Option name="variableValues"/>
        </Option>
      </customproperties>
      <blendMode>0</blendMode>
      <featureBlendMode>0</featureBlendMode>
      <layerOpacity>1</layerOpacity>
      <LinearlyInterpolatedDiagramRenderer upperHeight="5" upperWidth="5" classificationAttributeExpression="" lowerWidth="0" lowerHeight="0" upperValue="0" diagramType="Histogram" attributeLegend="1" lowerValue="0">
        <DiagramCategory direction="0" sizeType="MM" scaleBasedVisibility="0" stackedDiagramSpacing="0" width="15" opacity="1" diagramOrientation="Up" lineSizeScale="3x:0,0,0,0,0,0" labelPlacementMethod="XHeight" sizeScale="3x:0,0,0,0,0,0" scaleDependency="Area" barWidth="5" penAlpha="255" stackedDiagramSpacingUnit="MM" penColor="#000000" backgroundColor="#ffffff" rotationOffset="270" height="15" minimumSize="0" maxScaleDenominator="1e+08" showAxis="1" enabled="0" spacingUnitScale="3x:0,0,0,0,0,0" minScaleDenominator="0" backgroundAlpha="255" stackedDiagramSpacingUnitScale="3x:0,0,0,0,0,0" stackedDiagramMode="Horizontal" spacingUnit="MM" penWidth="0" lineSizeType="MM" spacing="5">
          <fontProperties strikethrough="0" bold="0" style="" underline="0" description="MS Shell Dlg 2,8.25,-1,5,50,0,0,0,0,0" italic="0"/>
          <attribute label="" field="" color="#000000" colorOpacity="1"/>
          <axisSymbol>
            <symbol force_rhr="0" is_animated="0" clip_to_extent="1" frame_rate="10" alpha="1" type="line" name="">
              <data_defined_properties>
                <Option type="Map">
                  <Option value="" type="QString" name="name"/>
                  <Option name="properties"/>
                  <Option value="collection" type="QString" name="type"/>
                </Option>
              </data_defined_properties>
              <layer class="SimpleLine" id="{a072a424-22f6-4e9d-aba9-14db98b0b4af}" locked="0" pass="0" enabled="1">
                <Option type="Map">
                  <Option value="0" type="QString" name="align_dash_pattern"/>
                  <Option value="square" type="QString" name="capstyle"/>
                  <Option value="5;2" type="QString" name="customdash"/>
                  <Option value="3x:0,0,0,0,0,0" type="QString" name="customdash_map_unit_scale"/>
                  <Option value="MM" type="QString" name="customdash_unit"/>
                  <Option value="0" type="QString" name="dash_pattern_offset"/>
                  <Option value="3x:0,0,0,0,0,0" type="QString" name="dash_pattern_offset_map_unit_scale"/>
                  <Option value="MM" type="QString" name="dash_pattern_offset_unit"/>
                  <Option value="0" type="QString" name="draw_inside_polygon"/>
                  <Option value="bevel" type="QString" name="joinstyle"/>
                  <Option value="35,35,35,255,rgb:0.13725490196078433,0.13725490196078433,0.13725490196078433,1" type="QString" name="line_color"/>
                  <Option value="solid" type="QString" name="line_style"/>
                  <Option value="0.26" type="QString" name="line_width"/>
                  <Option value="MM" type="QString" name="line_width_unit"/>
                  <Option value="0" type="QString" name="offset"/>
                  <Option value="3x:0,0,0,0,0,0" type="QString" name="offset_map_unit_scale"/>
                  <Option value="MM" type="QString" name="offset_unit"/>
                  <Option value="0" type="QString" name="ring_filter"/>
                  <Option value="0" type="QString" name="trim_distance_end"/>
                  <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_end_map_unit_scale"/>
                  <Option value="MM" type="QString" name="trim_distance_end_unit"/>
                  <Option value="0" type="QString" name="trim_distance_start"/>
                  <Option value="3x:0,0,0,0,0,0" type="QString" name="trim_distance_start_map_unit_scale"/>
                  <Option value="MM" type="QString" name="trim_distance_start_unit"/>
                  <Option value="0" type="QString" name="tweak_dash_pattern_on_corners"/>
                  <Option value="0" type="QString" name="use_custom_dash"/>
                  <Option value="3x:0,0,0,0,0,0" type="QString" name="width_map_unit_scale"/>
                </Option>
                <data_defined_properties>
                  <Option type="Map">
                    <Option value="" type="QString" name="name"/>
                    <Option name="properties"/>
                    <Option value="collection" type="QString" name="type"/>
                  </Option>
                </data_defined_properties>
              </layer>
            </symbol>
          </axisSymbol>
        </DiagramCategory>
      </LinearlyInterpolatedDiagramRenderer>
      <DiagramLayerSettings priority="0" zIndex="0" obstacle="0" placement="2" linePlacementFlags="18" showAll="1" dist="0">
        <properties>
          <Option type="Map">
            <Option value="" type="QString" name="name"/>
            <Option name="properties"/>
            <Option value="collection" type="QString" name="type"/>
          </Option>
        </properties>
      </DiagramLayerSettings>
      <geometryOptions geometryPrecision="0" removeDuplicateNodes="0">
        <activeChecks/>
        <checkConfiguration/>
      </geometryOptions>
      <legend showLabelLegend="0" type="default-vector"/>
      <referencedLayers/>
      <referencingLayers/>
      <fieldConfiguration>
        <field configurationFlags="NoFlag" name="pk">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="untersuchhal">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="schoben">
          <editWidget type="ValueRelation">
            <config>
              <Option type="Map">
                <Option value="false" type="bool" name="AllowMulti"/>
                <Option value="true" type="bool" name="AllowNull"/>
                <Option type="invalid" name="Description"/>
                <Option type="invalid" name="FilterExpression"/>
                <Option value="schnam" type="QString" name="Key"/>
                <Option value="schaechte20161220162259105" type="QString" name="Layer"/>
                <Option value="Schächte" type="QString" name="LayerName"/>
                <Option value="spatialite" type="QString" name="LayerProviderName"/>
                <Option value="dbname='demo.sqlite' table=&quot;schaechte&quot; (geop) sql=schachttyp = 'Schacht'" type="QString" name="LayerSource"/>
                <Option value="1" type="int" name="NofColumns"/>
                <Option value="true" type="bool" name="OrderByValue"/>
                <Option value="true" type="bool" name="UseCompleter"/>
                <Option value="schnam" type="QString" name="Value"/>
              </Option>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="schunten">
          <editWidget type="ValueRelation">
            <config>
              <Option type="Map">
                <Option value="false" type="bool" name="AllowMulti"/>
                <Option value="true" type="bool" name="AllowNull"/>
                <Option type="invalid" name="Description"/>
                <Option type="invalid" name="FilterExpression"/>
                <Option value="schnam" type="QString" name="Key"/>
                <Option value="schaechte20161220162259105" type="QString" name="Layer"/>
                <Option value="Schächte" type="QString" name="LayerName"/>
                <Option value="spatialite" type="QString" name="LayerProviderName"/>
                <Option value="dbname='demo.sqlite' table=&quot;schaechte&quot; (geop) sql=schachttyp = 'Schacht'" type="QString" name="LayerSource"/>
                <Option value="1" type="int" name="NofColumns"/>
                <Option value="true" type="bool" name="OrderByValue"/>
                <Option value="true" type="bool" name="UseCompleter"/>
                <Option value="schnam" type="QString" name="Value"/>
              </Option>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="id">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="untersuchtag">
          <editWidget type="TextEdit">
            <config>
              <Option type="Map">
                <Option value="false" type="bool" name="IsMultiline"/>
                <Option value="false" type="bool" name="UseHtml"/>
              </Option>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="untersuchrichtung">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="bandnr">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="videozaehler">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="inspektionslaenge">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="station">
          <editWidget type="TextEdit">
            <config>
              <Option type="Map">
                <Option value="false" type="bool" name="IsMultiline"/>
                <Option value="false" type="bool" name="UseHtml"/>
              </Option>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="stationtext">
          <editWidget type="TextEdit">
            <config>
              <Option type="Map">
                <Option value="false" type="bool" name="IsMultiline"/>
                <Option value="false" type="bool" name="UseHtml"/>
              </Option>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="timecode">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="video_offset">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="langtext">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="kuerzel">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="charakt1">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="charakt2">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="quantnr1">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="quantnr2">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="streckenschaden">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="streckenschaden_lfdnr">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="pos_von">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="pos_bis">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="auskleidung">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="foto_dateiname">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="film_dateiname">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="ordner_bild">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="ordner_video">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="filmtyp">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="video_start">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="video_ende">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="bw_bs">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="ZD">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="ZB">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="ZS">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="kommentar">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="createdat">
          <editWidget type="DateTime">
            <config>
              <Option type="Map">
                <Option value="true" type="bool" name="allow_null"/>
                <Option value="true" type="bool" name="calendar_popup"/>
                <Option value="dd.MM.yyyy HH:mm:ss" type="QString" name="display_format"/>
                <Option value="yyyy-MM-dd HH:mm:ss" type="QString" name="field_format"/>
                <Option value="false" type="bool" name="field_iso_format"/>
              </Option>
            </config>
          </editWidget>
        </field>
      </fieldConfiguration>
      <aliases>
        <alias field="pk" index="0" name=""/>
        <alias field="untersuchhal" index="1" name="Name"/>
        <alias field="schoben" index="2" name="Anfangsschacht"/>
        <alias field="schunten" index="3" name="Endschacht"/>
        <alias field="id" index="4" name="Inspektionsnr"/>
        <alias field="untersuchtag" index="5" name="Inspektionsdatum"/>
        <alias field="untersuchrichtung" index="6" name=""/>
        <alias field="bandnr" index="7" name=""/>
        <alias field="videozaehler" index="8" name="Videozähler"/>
        <alias field="inspektionslaenge" index="9" name="Inspektionslänge"/>
        <alias field="station" index="10" name="Station"/>
        <alias field="stationtext" index="11" name="Station Text"/>
        <alias field="timecode" index="12" name="Zeitstempel"/>
        <alias field="video_offset" index="13" name="Video Offset"/>
        <alias field="langtext" index="14" name=""/>
        <alias field="kuerzel" index="15" name="Kürzel"/>
        <alias field="charakt1" index="16" name=""/>
        <alias field="charakt2" index="17" name=""/>
        <alias field="quantnr1" index="18" name=""/>
        <alias field="quantnr2" index="19" name=""/>
        <alias field="streckenschaden" index="20" name="Streckenschaden"/>
        <alias field="streckenschaden_lfdnr" index="21" name="Streckenschaden Laufnummer"/>
        <alias field="pos_von" index="22" name="Position Anfang"/>
        <alias field="pos_bis" index="23" name="Position Ende"/>
        <alias field="auskleidung" index="24" name=""/>
        <alias field="foto_dateiname" index="25" name="Dateiname Foto"/>
        <alias field="film_dateiname" index="26" name="Dateiname Film"/>
        <alias field="ordner_bild" index="27" name="Ordner Foto"/>
        <alias field="ordner_video" index="28" name="Ordner Video"/>
        <alias field="filmtyp" index="29" name=""/>
        <alias field="video_start" index="30" name=""/>
        <alias field="video_ende" index="31" name=""/>
        <alias field="bw_bs" index="32" name=""/>
        <alias field="ZD" index="33" name=""/>
        <alias field="ZB" index="34" name=""/>
        <alias field="ZS" index="35" name=""/>
        <alias field="kommentar" index="36" name=""/>
        <alias field="createdat" index="37" name="bearbeitet"/>
      </aliases>
      <splitPolicies>
        <policy field="pk" policy="Duplicate"/>
        <policy field="untersuchhal" policy="Duplicate"/>
        <policy field="schoben" policy="Duplicate"/>
        <policy field="schunten" policy="Duplicate"/>
        <policy field="id" policy="Duplicate"/>
        <policy field="untersuchtag" policy="Duplicate"/>
        <policy field="untersuchrichtung" policy="Duplicate"/>
        <policy field="bandnr" policy="Duplicate"/>
        <policy field="videozaehler" policy="Duplicate"/>
        <policy field="inspektionslaenge" policy="Duplicate"/>
        <policy field="station" policy="Duplicate"/>
        <policy field="stationtext" policy="Duplicate"/>
        <policy field="timecode" policy="Duplicate"/>
        <policy field="video_offset" policy="Duplicate"/>
        <policy field="langtext" policy="Duplicate"/>
        <policy field="kuerzel" policy="Duplicate"/>
        <policy field="charakt1" policy="Duplicate"/>
        <policy field="charakt2" policy="Duplicate"/>
        <policy field="quantnr1" policy="Duplicate"/>
        <policy field="quantnr2" policy="Duplicate"/>
        <policy field="streckenschaden" policy="Duplicate"/>
        <policy field="streckenschaden_lfdnr" policy="Duplicate"/>
        <policy field="pos_von" policy="Duplicate"/>
        <policy field="pos_bis" policy="Duplicate"/>
        <policy field="auskleidung" policy="Duplicate"/>
        <policy field="foto_dateiname" policy="Duplicate"/>
        <policy field="film_dateiname" policy="Duplicate"/>
        <policy field="ordner_bild" policy="Duplicate"/>
        <policy field="ordner_video" policy="Duplicate"/>
        <policy field="filmtyp" policy="Duplicate"/>
        <policy field="video_start" policy="Duplicate"/>
        <policy field="video_ende" policy="Duplicate"/>
        <policy field="bw_bs" policy="Duplicate"/>
        <policy field="ZD" policy="Duplicate"/>
        <policy field="ZB" policy="Duplicate"/>
        <policy field="ZS" policy="Duplicate"/>
        <policy field="kommentar" policy="Duplicate"/>
        <policy field="createdat" policy="Duplicate"/>
      </splitPolicies>
      <duplicatePolicies>
        <policy field="pk" policy="Duplicate"/>
        <policy field="untersuchhal" policy="Duplicate"/>
        <policy field="schoben" policy="Duplicate"/>
        <policy field="schunten" policy="Duplicate"/>
        <policy field="id" policy="Duplicate"/>
        <policy field="untersuchtag" policy="Duplicate"/>
        <policy field="untersuchrichtung" policy="Duplicate"/>
        <policy field="bandnr" policy="Duplicate"/>
        <policy field="videozaehler" policy="Duplicate"/>
        <policy field="inspektionslaenge" policy="Duplicate"/>
        <policy field="station" policy="Duplicate"/>
        <policy field="stationtext" policy="Duplicate"/>
        <policy field="timecode" policy="Duplicate"/>
        <policy field="video_offset" policy="Duplicate"/>
        <policy field="langtext" policy="Duplicate"/>
        <policy field="kuerzel" policy="Duplicate"/>
        <policy field="charakt1" policy="Duplicate"/>
        <policy field="charakt2" policy="Duplicate"/>
        <policy field="quantnr1" policy="Duplicate"/>
        <policy field="quantnr2" policy="Duplicate"/>
        <policy field="streckenschaden" policy="Duplicate"/>
        <policy field="streckenschaden_lfdnr" policy="Duplicate"/>
        <policy field="pos_von" policy="Duplicate"/>
        <policy field="pos_bis" policy="Duplicate"/>
        <policy field="auskleidung" policy="Duplicate"/>
        <policy field="foto_dateiname" policy="Duplicate"/>
        <policy field="film_dateiname" policy="Duplicate"/>
        <policy field="ordner_bild" policy="Duplicate"/>
        <policy field="ordner_video" policy="Duplicate"/>
        <policy field="filmtyp" policy="Duplicate"/>
        <policy field="video_start" policy="Duplicate"/>
        <policy field="video_ende" policy="Duplicate"/>
        <policy field="bw_bs" policy="Duplicate"/>
        <policy field="ZD" policy="Duplicate"/>
        <policy field="ZB" policy="Duplicate"/>
        <policy field="ZS" policy="Duplicate"/>
        <policy field="kommentar" policy="Duplicate"/>
        <policy field="createdat" policy="Duplicate"/>
      </duplicatePolicies>
      <defaults>
        <default field="pk" expression="" applyOnUpdate="0"/>
        <default field="untersuchhal" expression="" applyOnUpdate="0"/>
        <default field="schoben" expression="" applyOnUpdate="0"/>
        <default field="schunten" expression="" applyOnUpdate="0"/>
        <default field="id" expression="" applyOnUpdate="0"/>
        <default field="untersuchtag" expression="" applyOnUpdate="0"/>
        <default field="untersuchrichtung" expression="" applyOnUpdate="0"/>
        <default field="bandnr" expression="" applyOnUpdate="0"/>
        <default field="videozaehler" expression="" applyOnUpdate="0"/>
        <default field="inspektionslaenge" expression="" applyOnUpdate="0"/>
        <default field="station" expression="" applyOnUpdate="0"/>
        <default field="stationtext" expression="" applyOnUpdate="0"/>
        <default field="timecode" expression="" applyOnUpdate="0"/>
        <default field="video_offset" expression="" applyOnUpdate="0"/>
        <default field="langtext" expression="" applyOnUpdate="0"/>
        <default field="kuerzel" expression="" applyOnUpdate="0"/>
        <default field="charakt1" expression="" applyOnUpdate="0"/>
        <default field="charakt2" expression="" applyOnUpdate="0"/>
        <default field="quantnr1" expression="" applyOnUpdate="0"/>
        <default field="quantnr2" expression="" applyOnUpdate="0"/>
        <default field="streckenschaden" expression="" applyOnUpdate="0"/>
        <default field="streckenschaden_lfdnr" expression="" applyOnUpdate="0"/>
        <default field="pos_von" expression="" applyOnUpdate="0"/>
        <default field="pos_bis" expression="" applyOnUpdate="0"/>
        <default field="auskleidung" expression="" applyOnUpdate="0"/>
        <default field="foto_dateiname" expression="" applyOnUpdate="0"/>
        <default field="film_dateiname" expression="" applyOnUpdate="0"/>
        <default field="ordner_bild" expression="" applyOnUpdate="0"/>
        <default field="ordner_video" expression="" applyOnUpdate="0"/>
        <default field="filmtyp" expression="" applyOnUpdate="0"/>
        <default field="video_start" expression="" applyOnUpdate="0"/>
        <default field="video_ende" expression="" applyOnUpdate="0"/>
        <default field="bw_bs" expression="" applyOnUpdate="0"/>
        <default field="ZD" expression="" applyOnUpdate="0"/>
        <default field="ZB" expression="" applyOnUpdate="0"/>
        <default field="ZS" expression="" applyOnUpdate="0"/>
        <default field="kommentar" expression="" applyOnUpdate="0"/>
        <default field="createdat" expression="" applyOnUpdate="0"/>
      </defaults>
      <constraints>
        <constraint notnull_strength="1" field="pk" constraints="3" exp_strength="0" unique_strength="1"/>
        <constraint notnull_strength="0" field="untersuchhal" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="schoben" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="schunten" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="id" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="untersuchtag" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="untersuchrichtung" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="bandnr" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="videozaehler" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="inspektionslaenge" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="station" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="stationtext" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="timecode" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="video_offset" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="langtext" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="kuerzel" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="charakt1" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="charakt2" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="quantnr1" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="quantnr2" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="streckenschaden" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="streckenschaden_lfdnr" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="pos_von" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="pos_bis" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="auskleidung" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="foto_dateiname" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="film_dateiname" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="ordner_bild" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="ordner_video" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="filmtyp" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="video_start" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="video_ende" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="bw_bs" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="ZD" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="ZB" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="ZS" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="kommentar" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="createdat" constraints="0" exp_strength="0" unique_strength="0"/>
      </constraints>
      <constraintExpressions>
        <constraint field="pk" exp="" desc=""/>
        <constraint field="untersuchhal" exp="" desc=""/>
        <constraint field="schoben" exp="" desc=""/>
        <constraint field="schunten" exp="" desc=""/>
        <constraint field="id" exp="" desc=""/>
        <constraint field="untersuchtag" exp="" desc=""/>
        <constraint field="untersuchrichtung" exp="" desc=""/>
        <constraint field="bandnr" exp="" desc=""/>
        <constraint field="videozaehler" exp="" desc=""/>
        <constraint field="inspektionslaenge" exp="" desc=""/>
        <constraint field="station" exp="" desc=""/>
        <constraint field="stationtext" exp="" desc=""/>
        <constraint field="timecode" exp="" desc=""/>
        <constraint field="video_offset" exp="" desc=""/>
        <constraint field="langtext" exp="" desc=""/>
        <constraint field="kuerzel" exp="" desc=""/>
        <constraint field="charakt1" exp="" desc=""/>
        <constraint field="charakt2" exp="" desc=""/>
        <constraint field="quantnr1" exp="" desc=""/>
        <constraint field="quantnr2" exp="" desc=""/>
        <constraint field="streckenschaden" exp="" desc=""/>
        <constraint field="streckenschaden_lfdnr" exp="" desc=""/>
        <constraint field="pos_von" exp="" desc=""/>
        <constraint field="pos_bis" exp="" desc=""/>
        <constraint field="auskleidung" exp="" desc=""/>
        <constraint field="foto_dateiname" exp="" desc=""/>
        <constraint field="film_dateiname" exp="" desc=""/>
        <constraint field="ordner_bild" exp="" desc=""/>
        <constraint field="ordner_video" exp="" desc=""/>
        <constraint field="filmtyp" exp="" desc=""/>
        <constraint field="video_start" exp="" desc=""/>
        <constraint field="video_ende" exp="" desc=""/>
        <constraint field="bw_bs" exp="" desc=""/>
        <constraint field="ZD" exp="" desc=""/>
        <constraint field="ZB" exp="" desc=""/>
        <constraint field="ZS" exp="" desc=""/>
        <constraint field="kommentar" exp="" desc=""/>
        <constraint field="createdat" exp="" desc=""/>
      </constraintExpressions>
      <expressionfields/>
      <attributeactions>
        <defaultAction value="{9af77687-1c82-4624-b777-9a1b9d48ecb3}" key="Canvas"/>
        <actionsetting icon="" notificationMessage="" id="{bb35f5ca-7e7f-44b7-bfaa-ffea0d960666}" isEnabledOnlyWhenEditable="0" action="from qkan.tools.zeige_video import ShowMedien&#13;&#10;&#13;&#10;ShowMedien(filepath_relative = '[%replace(foto_dateiname,'\\', '/')%]', art = 'Haltung').show_foto()&#13;&#10;" capture="0" type="1" shortTitle="Foto öffnen" name="Foto öffnen">
          <actionScope id="Canvas"/>
          <actionScope id="Feature"/>
        </actionsetting>
        <actionsetting icon="" notificationMessage="" id="{3a3384dc-9a4e-4d34-909c-74537cee71fa}" isEnabledOnlyWhenEditable="0" action="from qkan.tools.zeige_video import ShowMedien&#13;&#10;&#13;&#10;ShowMedien(&#13;&#10;    filepath_relative = '[%replace(film_dateiname,'\\', '/')%]',&#13;&#10;    art = 'Haltung',&#13;&#10;    time_code = '[%timecode%]',&#13;&#10;    video_offset = '[%video_offset%]'&#13;&#10;).show_video()&#13;&#10;" capture="0" type="1" shortTitle="Video abspielen" name="Video abspielen">
          <actionScope id="Canvas"/>
          <actionScope id="Feature"/>
        </actionsetting>
        <actionsetting icon="" notificationMessage="" id="{9af77687-1c82-4624-b777-9a1b9d48ecb3}" isEnabledOnlyWhenEditable="0" action="from qkan.tools.zeige_video import ShowMedien&#13;&#10;&#13;&#10;ShowMedien(&#13;&#10;    filepath_relative = '[%replace(film_dateiname,'\\', '/')%]',&#13;&#10;    art = 'Haltung'&#13;&#10;).show_panoramo()&#13;&#10;" capture="0" type="1" shortTitle="Panoramo abspielen" name="Panoramo abspielen">
          <actionScope id="Canvas"/>
          <actionScope id="Feature"/>
        </actionsetting>
      </attributeactions>
      <attributetableconfig sortOrder="1" sortExpression="&quot;untersuchtag&quot;" actionWidgetStyle="dropDown">
        <columns>
          <column type="field" hidden="0" name="pk" width="-1"/>
          <column type="field" hidden="0" name="untersuchhal" width="-1"/>
          <column type="field" hidden="0" name="schoben" width="-1"/>
          <column type="field" hidden="0" name="schunten" width="-1"/>
          <column type="field" hidden="0" name="id" width="-1"/>
          <column type="field" hidden="0" name="untersuchtag" width="-1"/>
          <column type="field" hidden="0" name="bandnr" width="-1"/>
          <column type="field" hidden="0" name="videozaehler" width="-1"/>
          <column type="field" hidden="0" name="inspektionslaenge" width="-1"/>
          <column type="field" hidden="0" name="station" width="-1"/>
          <column type="field" hidden="0" name="stationtext" width="-1"/>
          <column type="field" hidden="0" name="timecode" width="-1"/>
          <column type="field" hidden="0" name="video_offset" width="-1"/>
          <column type="field" hidden="0" name="langtext" width="-1"/>
          <column type="field" hidden="0" name="kuerzel" width="-1"/>
          <column type="field" hidden="0" name="charakt1" width="-1"/>
          <column type="field" hidden="0" name="charakt2" width="-1"/>
          <column type="field" hidden="0" name="quantnr1" width="-1"/>
          <column type="field" hidden="0" name="quantnr2" width="-1"/>
          <column type="field" hidden="0" name="streckenschaden" width="-1"/>
          <column type="field" hidden="0" name="streckenschaden_lfdnr" width="-1"/>
          <column type="field" hidden="0" name="pos_von" width="-1"/>
          <column type="field" hidden="0" name="pos_bis" width="-1"/>
          <column type="field" hidden="0" name="foto_dateiname" width="302"/>
          <column type="field" hidden="0" name="film_dateiname" width="347"/>
          <column type="field" hidden="0" name="ordner_bild" width="-1"/>
          <column type="field" hidden="0" name="ordner_video" width="-1"/>
          <column type="field" hidden="0" name="filmtyp" width="-1"/>
          <column type="field" hidden="0" name="video_start" width="-1"/>
          <column type="field" hidden="0" name="video_ende" width="-1"/>
          <column type="field" hidden="0" name="ZD" width="-1"/>
          <column type="field" hidden="0" name="ZB" width="-1"/>
          <column type="field" hidden="0" name="ZS" width="-1"/>
          <column type="field" hidden="0" name="kommentar" width="-1"/>
          <column type="field" hidden="0" name="createdat" width="-1"/>
          <column type="field" hidden="0" name="untersuchrichtung" width="-1"/>
          <column type="field" hidden="0" name="bw_bs" width="-1"/>
          <column type="field" hidden="0" name="auskleidung" width="-1"/>
          <column type="actions" hidden="1" width="-1"/>
        </columns>
      </attributetableconfig>
      <conditionalstyles>
        <rowstyles/>
        <fieldstyles/>
      </conditionalstyles>
      <storedexpressions/>
      <editforminit/>
      <editforminitcodesource>0</editforminitcodesource>
      <editforminitfilepath/>
      <featformsuppress>0</featformsuppress>
      <editorlayout>uifilelayout</editorlayout>
      <editable>
        <field editable="1" name="ZB"/>
        <field editable="1" name="ZD"/>
        <field editable="1" name="ZS"/>
        <field editable="1" name="auskleidung"/>
        <field editable="1" name="bandnr"/>
        <field editable="1" name="bw_bs"/>
        <field editable="1" name="charakt1"/>
        <field editable="1" name="charakt2"/>
        <field editable="1" name="createdat"/>
        <field editable="1" name="film_dateiname"/>
        <field editable="1" name="filmtyp"/>
        <field editable="1" name="foto_dateiname"/>
        <field editable="1" name="id"/>
        <field editable="1" name="inspektionslaenge"/>
        <field editable="1" name="kommentar"/>
        <field editable="1" name="kuerzel"/>
        <field editable="1" name="langtext"/>
        <field editable="1" name="ordner_bild"/>
        <field editable="1" name="ordner_video"/>
        <field editable="1" name="pk"/>
        <field editable="1" name="pos_bis"/>
        <field editable="1" name="pos_von"/>
        <field editable="1" name="quantnr1"/>
        <field editable="1" name="quantnr2"/>
        <field editable="1" name="richtung"/>
        <field editable="1" name="schoben"/>
        <field editable="1" name="schunten"/>
        <field editable="1" name="station"/>
        <field editable="1" name="stationtext"/>
        <field editable="1" name="streckenschaden"/>
        <field editable="1" name="streckenschaden_lfdnr"/>
        <field editable="1" name="timecode"/>
        <field editable="1" name="untersuchhal"/>
        <field editable="1" name="untersuchrichtung"/>
        <field editable="1" name="untersuchtag"/>
        <field editable="1" name="video_ende"/>
        <field editable="1" name="video_offset"/>
        <field editable="1" name="video_start"/>
        <field editable="1" name="videozaehler"/>
      </editable>
      <labelOnTop>
        <field labelOnTop="0" name="ZB"/>
        <field labelOnTop="0" name="ZD"/>
        <field labelOnTop="0" name="ZS"/>
        <field labelOnTop="0" name="auskleidung"/>
        <field labelOnTop="0" name="bandnr"/>
        <field labelOnTop="0" name="bw_bs"/>
        <field labelOnTop="0" name="charakt1"/>
        <field labelOnTop="0" name="charakt2"/>
        <field labelOnTop="0" name="createdat"/>
        <field labelOnTop="0" name="film_dateiname"/>
        <field labelOnTop="0" name="filmtyp"/>
        <field labelOnTop="0" name="foto_dateiname"/>
        <field labelOnTop="0" name="id"/>
        <field labelOnTop="0" name="inspektionslaenge"/>
        <field labelOnTop="0" name="kommentar"/>
        <field labelOnTop="0" name="kuerzel"/>
        <field labelOnTop="0" name="langtext"/>
        <field labelOnTop="0" name="ordner_bild"/>
        <field labelOnTop="0" name="ordner_video"/>
        <field labelOnTop="0" name="pk"/>
        <field labelOnTop="0" name="pos_bis"/>
        <field labelOnTop="0" name="pos_von"/>
        <field labelOnTop="0" name="quantnr1"/>
        <field labelOnTop="0" name="quantnr2"/>
        <field labelOnTop="0" name="richtung"/>
        <field labelOnTop="0" name="schoben"/>
        <field labelOnTop="0" name="schunten"/>
        <field labelOnTop="0" name="station"/>
        <field labelOnTop="0" name="stationtext"/>
        <field labelOnTop="0" name="streckenschaden"/>
        <field labelOnTop="0" name="streckenschaden_lfdnr"/>
        <field labelOnTop="0" name="timecode"/>
        <field labelOnTop="0" name="untersuchhal"/>
        <field labelOnTop="0" name="untersuchrichtung"/>
        <field labelOnTop="0" name="untersuchtag"/>
        <field labelOnTop="0" name="video_ende"/>
        <field labelOnTop="0" name="video_offset"/>
        <field labelOnTop="0" name="video_start"/>
        <field labelOnTop="0" name="videozaehler"/>
      </labelOnTop>
      <reuseLastValue>
        <field name="ZB" reuseLastValue="0"/>
        <field name="ZD" reuseLastValue="0"/>
        <field name="ZS" reuseLastValue="0"/>
        <field name="auskleidung" reuseLastValue="0"/>
        <field name="bandnr" reuseLastValue="0"/>
        <field name="bw_bs" reuseLastValue="0"/>
        <field name="charakt1" reuseLastValue="0"/>
        <field name="charakt2" reuseLastValue="0"/>
        <field name="createdat" reuseLastValue="0"/>
        <field name="film_dateiname" reuseLastValue="0"/>
        <field name="filmtyp" reuseLastValue="0"/>
        <field name="foto_dateiname" reuseLastValue="0"/>
        <field name="id" reuseLastValue="0"/>
        <field name="inspektionslaenge" reuseLastValue="0"/>
        <field name="kommentar" reuseLastValue="0"/>
        <field name="kuerzel" reuseLastValue="0"/>
        <field name="langtext" reuseLastValue="0"/>
        <field name="ordner_bild" reuseLastValue="0"/>
        <field name="ordner_video" reuseLastValue="0"/>
        <field name="pk" reuseLastValue="0"/>
        <field name="pos_bis" reuseLastValue="0"/>
        <field name="pos_von" reuseLastValue="0"/>
        <field name="quantnr1" reuseLastValue="0"/>
        <field name="quantnr2" reuseLastValue="0"/>
        <field name="richtung" reuseLastValue="0"/>
        <field name="schoben" reuseLastValue="0"/>
        <field name="schunten" reuseLastValue="0"/>
        <field name="station" reuseLastValue="0"/>
        <field name="stationtext" reuseLastValue="0"/>
        <field name="streckenschaden" reuseLastValue="0"/>
        <field name="streckenschaden_lfdnr" reuseLastValue="0"/>
        <field name="timecode" reuseLastValue="0"/>
        <field name="untersuchhal" reuseLastValue="0"/>
        <field name="untersuchrichtung" reuseLastValue="0"/>
        <field name="untersuchtag" reuseLastValue="0"/>
        <field name="video_ende" reuseLastValue="0"/>
        <field name="video_offset" reuseLastValue="0"/>
        <field name="video_start" reuseLastValue="0"/>
        <field name="videozaehler" reuseLastValue="0"/>
      </reuseLastValue>
      <dataDefinedFieldProperties/>
      <widgets/>
      <previewExpression>format_date( untersuchtag, 'dd.MM.yyyy: ') || langtext</previewExpression>
      <mapTip enabled="1"/>
    </qgis>
