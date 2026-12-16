<?xml version='1.0' encoding='UTF-8'?>
<!DOCTYPE qgis PUBLIC "http://mrcc.com/qgis.dtd" "SYSTEM">
<qgis styleCategories="AllStyleCategories" maxScale="0" minScale="100000000" labelsEnabled="0" simplifyLocal="1" simplifyAlgorithm="0" readOnly="0" version="3.28.13-Firenze" simplifyDrawingHints="1" symbologyReferenceScale="-1" hasScaleBasedVisibilityFlag="0" simplifyDrawingTol="1" simplifyMaxScale="1">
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
            <layer class="SimpleLine" id="{4e2e5ff3-5e18-4eaf-8d3f-814f47f22f3f}" locked="0" pass="0" enabled="1">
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
            <layer class="SimpleFill" id="{75cef206-087d-43fc-996d-4a3041a2aada}" locked="0" pass="0" enabled="1">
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
            <layer class="SimpleMarker" id="{da0dfe0b-dfd8-40a5-9e32-f882062da3d0}" locked="0" pass="0" enabled="1">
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
      <userNotes value="&lt;!DOCTYPE HTML PUBLIC &quot;-//W3C//DTD HTML 4.0//EN&quot; &quot;http://www.w3.org/TR/REC-html40/strict.dtd&quot;>&#10;&lt;html>&lt;head>&lt;meta name=&quot;qrichtext&quot; content=&quot;1&quot; />&lt;style type=&quot;text/css&quot;>&#10;p, li { white-space: pre-wrap; }&#10;&lt;/style>&lt;/head>&lt;body style=&quot; font-family:'MS Shell Dlg 2'; font-size:10pt; font-weight:400; font-style:normal;&quot;>&#10;&lt;p style=&quot; margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px;&quot;>Filterung nach Inspektionsdatum über das Aktionen-Symbol&lt;/p>&#10;&lt;p style=&quot;-qt-paragraph-type:empty; margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px;&quot;>&lt;br />&lt;/p>&#10;&lt;p style=&quot; margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px;&quot;>&lt;a href=&quot;https://qkan.eu&quot;>&lt;span style=&quot; text-decoration: underline; color:#0000ff;&quot;>Zur QKan-Dokumentation&lt;/span>&lt;/a>&lt;/p>&lt;/body>&lt;/html>"/>
      <renderer-v2 forceraster="0" enableorderby="0" symbollevels="0" referencescale="-1" type="RuleRenderer">
        <rules key="{4c108ca8-1203-477a-9f48-96d4e381b74c}">
          <rule symbol="0" label="Zustandsklasse 0, starker Mangel, Gefahr im Verzug" filter="min(coalesce(max_ZD, max_ZB, max_ZS), coalesce(max_ZB, max_ZS, max_ZD), coalesce(max_ZS, max_ZD, max_ZB)) = 0 AND id = 1" key="{14f6fa52-828b-4173-9779-a734185c7d50}"/>
          <rule symbol="1" label="Zustandsklasse 1, starker Mangel" filter="min(coalesce(max_ZD, max_ZB, max_ZS), coalesce(max_ZB, max_ZS, max_ZD), coalesce(max_ZS, max_ZD, max_ZB)) = 1 AND id = 1" key="{6ac64b31-87c5-46df-b895-c8f9618ff645}"/>
          <rule symbol="2" label="Zustandsklasse 2, mittlerer Mangel" filter="min(coalesce(max_ZD, max_ZB, max_ZS), coalesce(max_ZB, max_ZS, max_ZD), coalesce(max_ZS, max_ZD, max_ZB)) = 2 AND id = 1" key="{9c39bafb-a521-44a9-a29e-0fb200ff73c2}"/>
          <rule symbol="3" label="Zustandsklasse 3, leichter Mangel" filter="min(coalesce(max_ZD, max_ZB, max_ZS), coalesce(max_ZB, max_ZS, max_ZD), coalesce(max_ZS, max_ZD, max_ZB)) = 3 AND id = 1" key="{dbe7c6f4-43a6-47c8-8dd3-f4d395b62016}"/>
          <rule symbol="4" label="Zustandsklasse 4, geringfügiger Mangel" filter="min(coalesce(max_ZD, max_ZB, max_ZS), coalesce(max_ZB, max_ZS, max_ZD), coalesce(max_ZS, max_ZD, max_ZB)) = 4 AND id = 1" key="{857733ab-acb9-405b-aa85-9270d8a95091}"/>
          <rule symbol="5" label="Zustandsklasse 5, kein Mangel" filter="min(coalesce(max_ZD, max_ZB, max_ZS), coalesce(max_ZB, max_ZS, max_ZD), coalesce(max_ZS, max_ZD, max_ZB)) = 5 AND id = 1" key="{a5aced04-09fd-409a-9f4b-ca71ca17d7bd}"/>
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
            <layer class="SimpleLine" id="{22ce6b1d-2323-4148-b2bd-e0fb592d3867}" locked="0" pass="0" enabled="1">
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
                <Option value="255,21,21,255,rgb:1,0.08235294117647059,0.08235294117647059,1" type="QString" name="line_color"/>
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
            <layer class="SimpleLine" id="{9bc2877e-6c54-4d82-8604-41259a2c10c8}" locked="0" pass="0" enabled="1">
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
            <layer class="SimpleLine" id="{21ab595e-f8e7-4f37-967f-76f64277e280}" locked="0" pass="0" enabled="1">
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
            <layer class="SimpleLine" id="{7ec3d7e9-7a5d-441a-8e6a-86a4706e4d73}" locked="0" pass="0" enabled="1">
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
            <layer class="SimpleLine" id="{b51c62aa-3453-4404-bf8e-df0b47bf4924}" locked="0" pass="0" enabled="1">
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
            <layer class="SimpleLine" id="{1788536a-9d1c-4f50-adee-8afeac20e372}" locked="0" pass="0" enabled="1">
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
            <layer class="SimpleLine" id="{8eb9a231-58f7-4727-9d22-dbba3ce7b870}" locked="0" pass="0" enabled="1">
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
                <Option value="203,203,203,255,rgb:0.79607843137254897,0.79607843137254897,0.79607843137254897,1" type="QString" name="line_color"/>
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
            <layer class="SimpleLine" id="{20b8f55a-6ae5-4697-bdf4-7255ded4f05a}" locked="0" pass="0" enabled="1">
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
      <customproperties>
        <Option type="Map">
          <Option value="copy" type="QString" name="QFieldSync/action"/>
          <Option value="{}" type="QString" name="QFieldSync/attachment_accepted_types"/>
          <Option value="{}" type="QString" name="QFieldSync/attachment_naming"/>
          <Option type="invalid" name="QFieldSync/attribute_editing_locked_expression"/>
          <Option value="offline" type="QString" name="QFieldSync/cloud_action"/>
          <Option type="invalid" name="QFieldSync/feature_addition_locked_expression"/>
          <Option type="invalid" name="QFieldSync/feature_deletion_locked_expression"/>
          <Option type="invalid" name="QFieldSync/geometry_editing_locked_expression"/>
          <Option value="{}" type="QString" name="QFieldSync/photo_naming"/>
          <Option value="{}" type="QString" name="QFieldSync/relationship_maximum_visible"/>
          <Option value="30" type="int" name="QFieldSync/tracking_distance_requirement_minimum_meters"/>
          <Option value="1" type="int" name="QFieldSync/tracking_erroneous_distance_safeguard_maximum_meters"/>
          <Option value="0" type="int" name="QFieldSync/tracking_measurement_type"/>
          <Option value="30" type="int" name="QFieldSync/tracking_time_requirement_interval_seconds"/>
          <Option value="0" type="int" name="QFieldSync/value_map_button_interface_threshold"/>
          <Option type="List" name="dualview/previewExpressions">
            <Option value="haltnam || ' (' || untersuchtag || ')'" type="QString"/>
          </Option>
          <Option value="0" type="int" name="embeddedWidgets/count"/>
          <Option value="&lt;!DOCTYPE HTML PUBLIC &quot;-//W3C//DTD HTML 4.0//EN&quot; &quot;http://www.w3.org/TR/REC-html40/strict.dtd&quot;>&#10;&lt;html>&lt;head>&lt;meta name=&quot;qrichtext&quot; content=&quot;1&quot; />&lt;style type=&quot;text/css&quot;>&#10;p, li { white-space: pre-wrap; }&#10;&lt;/style>&lt;/head>&lt;body style=&quot; font-family:'MS Shell Dlg 2'; font-size:10pt; font-weight:400; font-style:normal;&quot;>&#10;&lt;p style=&quot; margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px;&quot;>Filterung nach Inspektionsdatum über das Aktionen-Symbol&lt;/p>&#10;&lt;p style=&quot;-qt-paragraph-type:empty; margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px;&quot;>&lt;br />&lt;/p>&#10;&lt;p style=&quot; margin-top:0px; margin-bottom:0px; margin-left:0px; margin-right:0px; -qt-block-indent:0; text-indent:0px;&quot;>&lt;a href=&quot;https://qkan.eu&quot;>&lt;span style=&quot; text-decoration: underline; color:#0000ff;&quot;>Zur QKan-Dokumentation&lt;/span>&lt;/a>&lt;/p>&lt;/body>&lt;/html>" type="QString" name="userNotes"/>
          <Option type="invalid" name="variableNames"/>
          <Option type="invalid" name="variableValues"/>
        </Option>
      </customproperties>
      <blendMode>0</blendMode>
      <featureBlendMode>0</featureBlendMode>
      <layerOpacity>1</layerOpacity>
      <LinearlyInterpolatedDiagramRenderer upperHeight="5" upperWidth="5" classificationAttributeExpression="" lowerWidth="0" lowerHeight="0" upperValue="0" diagramType="Histogram" attributeLegend="1" lowerValue="0">
        <DiagramCategory direction="0" sizeType="MM" scaleBasedVisibility="0" stackedDiagramSpacing="0" width="15" opacity="1" diagramOrientation="Up" lineSizeScale="3x:0,0,0,0,0,0" labelPlacementMethod="XHeight" sizeScale="3x:0,0,0,0,0,0" scaleDependency="Area" barWidth="5" penAlpha="255" stackedDiagramSpacingUnit="MM" penColor="#000000" backgroundColor="#ffffff" rotationOffset="270" height="15" minimumSize="0" maxScaleDenominator="1e+08" showAxis="1" enabled="0" spacingUnitScale="3x:0,0,0,0,0,0" minScaleDenominator="0" backgroundAlpha="255" stackedDiagramSpacingUnitScale="3x:0,0,0,0,0,0" stackedDiagramMode="Horizontal" spacingUnit="MM" penWidth="0" lineSizeType="MM" spacing="5">
          <fontProperties strikethrough="0" bold="0" style="" underline="0" description="MS Shell Dlg 2,7.8,-1,5,50,0,0,0,0,0" italic="0"/>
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
              <layer class="SimpleLine" id="{fd907cba-2fba-405e-8f77-f5b8e20d7a26}" locked="0" pass="0" enabled="1">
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
        <field configurationFlags="NoFlag" name="haltnam">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="bezugspunkt">
          <editWidget type="ValueMap">
            <config>
              <Option type="Map">
                <Option type="List" name="map">
                  <Option type="Map">
                    <Option value="Rohranfang" type="QString" name="Rohranfang"/>
                  </Option>
                  <Option type="Map">
                    <Option value="Gerinnemittelpunkt" type="QString" name="Gerinnemittelpunkt"/>
                  </Option>
                </Option>
              </Option>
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
        <field configurationFlags="NoFlag" name="hoehe">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="breite">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="laenge">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="baujahr">
          <editWidget type="TextEdit">
            <config>
              <Option/>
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
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="untersucher">
          <editWidget type="TextEdit">
            <config>
              <Option/>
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
        <field configurationFlags="NoFlag" name="wetter">
          <editWidget type="TextEdit">
            <config>
              <Option type="Map">
                <Option value="false" type="bool" name="IsMultiline"/>
                <Option value="false" type="bool" name="UseHtml"/>
              </Option>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="reinigung">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="bewertungsart">
          <editWidget type="TextEdit">
            <config>
              <Option type="Map">
                <Option value="false" type="bool" name="IsMultiline"/>
                <Option value="false" type="bool" name="UseHtml"/>
              </Option>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="bewertungstag">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="strasse">
          <editWidget type="TextEdit">
            <config>
              <Option type="Map">
                <Option value="false" type="bool" name="IsMultiline"/>
                <Option value="false" type="bool" name="UseHtml"/>
              </Option>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="datenart">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="auftragsbezeichnung">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="max_ZD">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="max_ZB">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="max_ZS">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="xschob">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="yschob">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="xschun">
          <editWidget type="TextEdit">
            <config>
              <Option/>
            </config>
          </editWidget>
        </field>
        <field configurationFlags="NoFlag" name="yschun">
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
        <alias field="haltnam" index="1" name="Name"/>
        <alias field="bezugspunkt" index="2" name="Bezugspunkt"/>
        <alias field="schoben" index="3" name="Anfangsschacht"/>
        <alias field="schunten" index="4" name="Endschacht"/>
        <alias field="hoehe" index="5" name="Profilhöhe"/>
        <alias field="breite" index="6" name="Profilbreite"/>
        <alias field="laenge" index="7" name="Haltungslänge"/>
        <alias field="baujahr" index="8" name="Baujahr"/>
        <alias field="id" index="9" name="Inspektionsnr"/>
        <alias field="untersuchtag" index="10" name="Inspektionsdatum"/>
        <alias field="untersucher" index="11" name="durchgeführt vom"/>
        <alias field="untersuchrichtung" index="12" name=""/>
        <alias field="wetter" index="13" name="Wetter"/>
        <alias field="reinigung" index="14" name=""/>
        <alias field="bewertungsart" index="15" name="Bewertungsart"/>
        <alias field="bewertungstag" index="16" name="Bewertungstag"/>
        <alias field="strasse" index="17" name=""/>
        <alias field="datenart" index="18" name=""/>
        <alias field="auftragsbezeichnung" index="19" name=""/>
        <alias field="max_ZD" index="20" name=""/>
        <alias field="max_ZB" index="21" name=""/>
        <alias field="max_ZS" index="22" name=""/>
        <alias field="xschob" index="23" name=""/>
        <alias field="yschob" index="24" name=""/>
        <alias field="xschun" index="25" name=""/>
        <alias field="yschun" index="26" name=""/>
        <alias field="kommentar" index="27" name="Kommentar"/>
        <alias field="createdat" index="28" name="bearbeitet"/>
      </aliases>
      <splitPolicies>
        <policy field="pk" policy="Duplicate"/>
        <policy field="haltnam" policy="Duplicate"/>
        <policy field="bezugspunkt" policy="Duplicate"/>
        <policy field="schoben" policy="Duplicate"/>
        <policy field="schunten" policy="Duplicate"/>
        <policy field="hoehe" policy="Duplicate"/>
        <policy field="breite" policy="Duplicate"/>
        <policy field="laenge" policy="Duplicate"/>
        <policy field="baujahr" policy="Duplicate"/>
        <policy field="id" policy="Duplicate"/>
        <policy field="untersuchtag" policy="Duplicate"/>
        <policy field="untersucher" policy="Duplicate"/>
        <policy field="untersuchrichtung" policy="Duplicate"/>
        <policy field="wetter" policy="Duplicate"/>
        <policy field="reinigung" policy="Duplicate"/>
        <policy field="bewertungsart" policy="Duplicate"/>
        <policy field="bewertungstag" policy="Duplicate"/>
        <policy field="strasse" policy="Duplicate"/>
        <policy field="datenart" policy="Duplicate"/>
        <policy field="auftragsbezeichnung" policy="Duplicate"/>
        <policy field="max_ZD" policy="Duplicate"/>
        <policy field="max_ZB" policy="Duplicate"/>
        <policy field="max_ZS" policy="Duplicate"/>
        <policy field="xschob" policy="Duplicate"/>
        <policy field="yschob" policy="Duplicate"/>
        <policy field="xschun" policy="Duplicate"/>
        <policy field="yschun" policy="Duplicate"/>
        <policy field="kommentar" policy="Duplicate"/>
        <policy field="createdat" policy="Duplicate"/>
      </splitPolicies>
      <duplicatePolicies>
        <policy field="pk" policy="Duplicate"/>
        <policy field="haltnam" policy="Duplicate"/>
        <policy field="bezugspunkt" policy="Duplicate"/>
        <policy field="schoben" policy="Duplicate"/>
        <policy field="schunten" policy="Duplicate"/>
        <policy field="hoehe" policy="Duplicate"/>
        <policy field="breite" policy="Duplicate"/>
        <policy field="laenge" policy="Duplicate"/>
        <policy field="baujahr" policy="Duplicate"/>
        <policy field="id" policy="Duplicate"/>
        <policy field="untersuchtag" policy="Duplicate"/>
        <policy field="untersucher" policy="Duplicate"/>
        <policy field="untersuchrichtung" policy="Duplicate"/>
        <policy field="wetter" policy="Duplicate"/>
        <policy field="reinigung" policy="Duplicate"/>
        <policy field="bewertungsart" policy="Duplicate"/>
        <policy field="bewertungstag" policy="Duplicate"/>
        <policy field="strasse" policy="Duplicate"/>
        <policy field="datenart" policy="Duplicate"/>
        <policy field="auftragsbezeichnung" policy="Duplicate"/>
        <policy field="max_ZD" policy="Duplicate"/>
        <policy field="max_ZB" policy="Duplicate"/>
        <policy field="max_ZS" policy="Duplicate"/>
        <policy field="xschob" policy="Duplicate"/>
        <policy field="yschob" policy="Duplicate"/>
        <policy field="xschun" policy="Duplicate"/>
        <policy field="yschun" policy="Duplicate"/>
        <policy field="kommentar" policy="Duplicate"/>
        <policy field="createdat" policy="Duplicate"/>
      </duplicatePolicies>
      <defaults>
        <default field="pk" expression="" applyOnUpdate="0"/>
        <default field="haltnam" expression="" applyOnUpdate="0"/>
        <default field="bezugspunkt" expression="" applyOnUpdate="0"/>
        <default field="schoben" expression="" applyOnUpdate="0"/>
        <default field="schunten" expression="" applyOnUpdate="0"/>
        <default field="hoehe" expression="" applyOnUpdate="0"/>
        <default field="breite" expression="" applyOnUpdate="0"/>
        <default field="laenge" expression="" applyOnUpdate="0"/>
        <default field="baujahr" expression="" applyOnUpdate="0"/>
        <default field="id" expression="" applyOnUpdate="0"/>
        <default field="untersuchtag" expression="" applyOnUpdate="0"/>
        <default field="untersucher" expression="" applyOnUpdate="0"/>
        <default field="untersuchrichtung" expression="" applyOnUpdate="0"/>
        <default field="wetter" expression="" applyOnUpdate="0"/>
        <default field="reinigung" expression="" applyOnUpdate="0"/>
        <default field="bewertungsart" expression="" applyOnUpdate="0"/>
        <default field="bewertungstag" expression="" applyOnUpdate="0"/>
        <default field="strasse" expression="" applyOnUpdate="0"/>
        <default field="datenart" expression="" applyOnUpdate="0"/>
        <default field="auftragsbezeichnung" expression="" applyOnUpdate="0"/>
        <default field="max_ZD" expression="" applyOnUpdate="0"/>
        <default field="max_ZB" expression="" applyOnUpdate="0"/>
        <default field="max_ZS" expression="" applyOnUpdate="0"/>
        <default field="xschob" expression="" applyOnUpdate="0"/>
        <default field="yschob" expression="" applyOnUpdate="0"/>
        <default field="xschun" expression="" applyOnUpdate="0"/>
        <default field="yschun" expression="" applyOnUpdate="0"/>
        <default field="kommentar" expression="" applyOnUpdate="0"/>
        <default field="createdat" expression=" format_date( now(), 'yyyy-MM-dd HH:mm:ss')" applyOnUpdate="0"/>
      </defaults>
      <constraints>
        <constraint notnull_strength="2" field="pk" constraints="3" exp_strength="0" unique_strength="2"/>
        <constraint notnull_strength="0" field="haltnam" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="bezugspunkt" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="schoben" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="schunten" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="hoehe" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="breite" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="laenge" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="baujahr" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="id" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="untersuchtag" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="untersucher" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="untersuchrichtung" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="wetter" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="reinigung" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="bewertungsart" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="bewertungstag" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="strasse" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="datenart" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="auftragsbezeichnung" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="max_ZD" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="max_ZB" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="max_ZS" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="xschob" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="yschob" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="xschun" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="yschun" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="kommentar" constraints="0" exp_strength="0" unique_strength="0"/>
        <constraint notnull_strength="0" field="createdat" constraints="0" exp_strength="0" unique_strength="0"/>
      </constraints>
      <constraintExpressions>
        <constraint field="pk" exp="" desc=""/>
        <constraint field="haltnam" exp="" desc=""/>
        <constraint field="bezugspunkt" exp="" desc=""/>
        <constraint field="schoben" exp="" desc=""/>
        <constraint field="schunten" exp="" desc=""/>
        <constraint field="hoehe" exp="" desc=""/>
        <constraint field="breite" exp="" desc=""/>
        <constraint field="laenge" exp="" desc=""/>
        <constraint field="baujahr" exp="" desc=""/>
        <constraint field="id" exp="" desc=""/>
        <constraint field="untersuchtag" exp="" desc=""/>
        <constraint field="untersucher" exp="" desc=""/>
        <constraint field="untersuchrichtung" exp="" desc=""/>
        <constraint field="wetter" exp="" desc=""/>
        <constraint field="reinigung" exp="" desc=""/>
        <constraint field="bewertungsart" exp="" desc=""/>
        <constraint field="bewertungstag" exp="" desc=""/>
        <constraint field="strasse" exp="" desc=""/>
        <constraint field="datenart" exp="" desc=""/>
        <constraint field="auftragsbezeichnung" exp="" desc=""/>
        <constraint field="max_ZD" exp="" desc=""/>
        <constraint field="max_ZB" exp="" desc=""/>
        <constraint field="max_ZS" exp="" desc=""/>
        <constraint field="xschob" exp="" desc=""/>
        <constraint field="yschob" exp="" desc=""/>
        <constraint field="xschun" exp="" desc=""/>
        <constraint field="yschun" exp="" desc=""/>
        <constraint field="kommentar" exp="" desc=""/>
        <constraint field="createdat" exp="" desc=""/>
      </constraintExpressions>
      <expressionfields/>
      <attributeactions>
        <defaultAction value="{00000000-0000-0000-0000-000000000000}" key="Canvas"/>
      </attributeactions>
      <attributetableconfig sortOrder="1" sortExpression="&quot;id&quot;" actionWidgetStyle="dropDown">
        <columns>
          <column type="field" hidden="0" name="pk" width="-1"/>
          <column type="field" hidden="0" name="haltnam" width="-1"/>
          <column type="field" hidden="0" name="bezugspunkt" width="151"/>
          <column type="field" hidden="0" name="schoben" width="-1"/>
          <column type="field" hidden="0" name="schunten" width="-1"/>
          <column type="field" hidden="0" name="hoehe" width="-1"/>
          <column type="field" hidden="0" name="breite" width="-1"/>
          <column type="field" hidden="0" name="laenge" width="-1"/>
          <column type="field" hidden="0" name="baujahr" width="-1"/>
          <column type="field" hidden="0" name="id" width="119"/>
          <column type="field" hidden="0" name="untersuchtag" width="100"/>
          <column type="field" hidden="0" name="untersucher" width="142"/>
          <column type="field" hidden="0" name="untersuchrichtung" width="146"/>
          <column type="field" hidden="0" name="wetter" width="-1"/>
          <column type="field" hidden="0" name="bewertungsart" width="-1"/>
          <column type="field" hidden="0" name="bewertungstag" width="-1"/>
          <column type="field" hidden="0" name="strasse" width="-1"/>
          <column type="field" hidden="0" name="datenart" width="-1"/>
          <column type="field" hidden="0" name="auftragsbezeichnung" width="166"/>
          <column type="field" hidden="0" name="max_ZD" width="-1"/>
          <column type="field" hidden="0" name="max_ZB" width="-1"/>
          <column type="field" hidden="0" name="max_ZS" width="-1"/>
          <column type="field" hidden="0" name="xschob" width="-1"/>
          <column type="field" hidden="0" name="yschob" width="100"/>
          <column type="field" hidden="0" name="xschun" width="100"/>
          <column type="field" hidden="0" name="yschun" width="100"/>
          <column type="field" hidden="0" name="kommentar" width="100"/>
          <column type="field" hidden="0" name="createdat" width="-1"/>
          <column type="field" hidden="0" name="reinigung" width="-1"/>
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
        <field editable="1" name="auftragsbezeichnung"/>
        <field editable="1" name="baujahr"/>
        <field editable="1" name="bewertungsart"/>
        <field editable="1" name="bewertungstag"/>
        <field editable="1" name="bezugspunkt"/>
        <field editable="1" name="breite"/>
        <field editable="1" name="createdat"/>
        <field editable="1" name="datenart"/>
        <field editable="1" name="haltnam"/>
        <field editable="1" name="hoehe"/>
        <field editable="1" name="id"/>
        <field editable="1" name="kommentar"/>
        <field editable="1" name="laenge"/>
        <field editable="1" name="max_ZB"/>
        <field editable="1" name="max_ZD"/>
        <field editable="1" name="max_ZS"/>
        <field editable="1" name="pk"/>
        <field editable="1" name="reinigung"/>
        <field editable="1" name="schoben"/>
        <field editable="1" name="schunten"/>
        <field editable="1" name="strasse"/>
        <field editable="0" name="umbenennung_haltung — Tabelle2_Field4"/>
        <field editable="0" name="umbennenung — Tabelle1_schnam_1"/>
        <field editable="1" name="untersucher"/>
        <field editable="1" name="untersuchrichtung"/>
        <field editable="1" name="untersuchtag"/>
        <field editable="1" name="wetter"/>
        <field editable="1" name="xschob"/>
        <field editable="1" name="xschun"/>
        <field editable="1" name="yschob"/>
        <field editable="1" name="yschun"/>
      </editable>
      <labelOnTop>
        <field labelOnTop="0" name="auftragsbezeichnung"/>
        <field labelOnTop="0" name="baujahr"/>
        <field labelOnTop="0" name="bewertungsart"/>
        <field labelOnTop="0" name="bewertungstag"/>
        <field labelOnTop="0" name="bezugspunkt"/>
        <field labelOnTop="0" name="breite"/>
        <field labelOnTop="0" name="createdat"/>
        <field labelOnTop="0" name="datenart"/>
        <field labelOnTop="0" name="haltnam"/>
        <field labelOnTop="0" name="hoehe"/>
        <field labelOnTop="0" name="id"/>
        <field labelOnTop="0" name="kommentar"/>
        <field labelOnTop="0" name="laenge"/>
        <field labelOnTop="0" name="max_ZB"/>
        <field labelOnTop="0" name="max_ZD"/>
        <field labelOnTop="0" name="max_ZS"/>
        <field labelOnTop="0" name="pk"/>
        <field labelOnTop="0" name="reinigung"/>
        <field labelOnTop="0" name="schoben"/>
        <field labelOnTop="0" name="schunten"/>
        <field labelOnTop="0" name="strasse"/>
        <field labelOnTop="0" name="umbenennung_haltung — Tabelle2_Field4"/>
        <field labelOnTop="0" name="umbennenung — Tabelle1_schnam_1"/>
        <field labelOnTop="0" name="untersucher"/>
        <field labelOnTop="0" name="untersuchrichtung"/>
        <field labelOnTop="0" name="untersuchtag"/>
        <field labelOnTop="0" name="wetter"/>
        <field labelOnTop="0" name="xschob"/>
        <field labelOnTop="0" name="xschun"/>
        <field labelOnTop="0" name="yschob"/>
        <field labelOnTop="0" name="yschun"/>
      </labelOnTop>
      <reuseLastValue>
        <field name="auftragsbezeichnung" reuseLastValue="0"/>
        <field name="baujahr" reuseLastValue="0"/>
        <field name="bewertungsart" reuseLastValue="0"/>
        <field name="bewertungstag" reuseLastValue="0"/>
        <field name="bezugspunkt" reuseLastValue="1"/>
        <field name="breite" reuseLastValue="0"/>
        <field name="createdat" reuseLastValue="0"/>
        <field name="datenart" reuseLastValue="0"/>
        <field name="haltnam" reuseLastValue="0"/>
        <field name="hoehe" reuseLastValue="0"/>
        <field name="id" reuseLastValue="0"/>
        <field name="kommentar" reuseLastValue="0"/>
        <field name="laenge" reuseLastValue="0"/>
        <field name="max_ZB" reuseLastValue="0"/>
        <field name="max_ZD" reuseLastValue="0"/>
        <field name="max_ZS" reuseLastValue="0"/>
        <field name="pk" reuseLastValue="0"/>
        <field name="reinigung" reuseLastValue="0"/>
        <field name="schoben" reuseLastValue="0"/>
        <field name="schunten" reuseLastValue="0"/>
        <field name="strasse" reuseLastValue="0"/>
        <field name="umbenennung_haltung — Tabelle2_Field4" reuseLastValue="0"/>
        <field name="umbennenung — Tabelle1_schnam_1" reuseLastValue="0"/>
        <field name="untersucher" reuseLastValue="0"/>
        <field name="untersuchrichtung" reuseLastValue="0"/>
        <field name="untersuchtag" reuseLastValue="0"/>
        <field name="wetter" reuseLastValue="0"/>
        <field name="xschob" reuseLastValue="0"/>
        <field name="xschun" reuseLastValue="0"/>
        <field name="yschob" reuseLastValue="0"/>
        <field name="yschun" reuseLastValue="0"/>
      </reuseLastValue>
      <dataDefinedFieldProperties/>
      <widgets/>
      <previewExpression>haltnam || ' (' || untersuchtag || ')'</previewExpression>
      <mapTip enabled="1">[% haltnam || ' (' || untersuchtag || ')' %]</mapTip>
    </qgis>
