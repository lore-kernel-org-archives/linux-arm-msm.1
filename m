Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798295804;
	b=2jCEjSwSNurM+/YiK6EYEcVt5r9g1AUmwh5STU6M72Lb+FnfmH6L1j/aR7pVh3SpdIF9
	 pVmUfPkCWWGqJLVWGc//58hYyA/DQdhRZYct7SDEsfA7zuUTlJHFVzO8nyJnEWinJGENW
	 bpG9mldhU4rjiKHyhbjMt9YLhr6MHy8ZgfwE7zY8OuIlaIEbEY+o8pyxnyuLYv2g14cV2
	 q1bfk581SxYV1K/GR6Sbey8Ktyiox9HdDRNcZHVBw2eEXm0jnEHUUfAi3Jn+W6tEhqotK
	 UvsxzeLDBnlciyx2a7RAKe06++036dY6+bANG0ALfLxewCEGdIO6FjOypBpPQwVkexQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798295804;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SXbtqVX9pp7X2w0j4TAk0OqMTs+g0/x2d3BC48Im58E=;
	b=C3BcKX24GF0pnugHHz2mxBT6vCpqLtJMkk59l1bR9D36brmgBMmSCg/wlPTKqSHhvvZh
	 HglxL0DONAy9p/8AFLJldyjNrhEggiSP1fQJpyEbybkPsc23kVypkvI45xfZ/g2zqpaYq
	 OO/glH6h87yKNFS91q3M+5YiwP7RJB/+Ka3QB7v6RuZcvtE+9GnCAvrmFvJcPs4N6+R60
	 VCoaG1EI6jOP1+xHr0YLwwRMnvyXboq9gKXzFGQkQU+WEMezkiSvQVn6FWjq51ASfuPxF
	 rVV/4j+xOZutUCs8+8BhBmNQL18FQ2AP6y5yN5zB2OnLluI9GcAJDye34EOkpb7reXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="NGbR6D/K";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c7xWCh17;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23D48606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 14:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23D48606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NGbR6D/K;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c7xWCh17
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQD6FD31447993
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 14:36:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=SXbtqVX9pp7X2w0j4TAk0OqM
	Ts+g0/x2d3BC48Im58E=; b=NGbR6D/KsBi4pZ9buKiroGqUXz9CCTruXrum+YnB
	2oB+yqz36wUqB+OpkQTLyL55rYbyjBmWceEQuBPxDkFFDk5iHRV4GMdgXjKWsHtn
	P7IqZRVha70Yv+SlyF69sygEpR/cJ/Ot9tL6Ez+Xy6PzOUbCmTtIcN0Ayu21VN7l
	VsCMzQHfFYTQHGGDNbFo3Jag6mvWRlxlai8cKFCc+MhFA1UuZcOl2XLvZjWjxNhv
	XyNPqU7f+Q/mZin7up2a46ikjiET+GojKafMkA0cePfzlxcz+oyF2ewX7Yg5OUsJ
	54Ad1wD3Rqcuj5mj4ncIvyv/FWyiH5ZqJ4USk7e2avgosg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5t0rtj0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 14:36:42 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-953c4593a2dso803996085a.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 06:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798295802; x=1798900602; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SXbtqVX9pp7X2w0j4TAk0OqMTs+g0/x2d3BC48Im58E=;
        b=c7xWCh17gloYHfmSeOOUNHRvisIHiO4Kjcu1p8PRJw+7CvmWq7SV0y63WOEQfZZpMW
         LFfw8JFQ+wP6lopjpNw98k/SriPWWm4pd7RXx36WiN8YvfT34dRFax+Wr0SOo6Mpcwgx
         GqjOsmvGCPI8nbSrXT7Y+kCSHP0MWSuxIe5mNU7pbJrKk+xiWb83534FoAjYQoyGZcE4
         bb8sQMGUDg1wTE9mq6V3NQl5QAnjWoR04kygO+GlShRkMHg4+nm145CR14E7S2IdZQCC
         IarnvCe2Ce3f+8dflosVhddCCAEykiWxg+35l5R5cnxYqWkTLpNdlvTkB7gWb0z8q7pQ
         wsaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798295802; x=1798900602;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SXbtqVX9pp7X2w0j4TAk0OqMTs+g0/x2d3BC48Im58E=;
        b=hwuWGWpvgphhT6BhkNb+xjkS3BsyQlPil7TGs4C9bWk+R/1qeVrDG/Q9T5oV9WoZn2
         K3nYe6tO8TeOTjC/LT4t93mL0ShATIJUQI+v2DVxyA0Kv10fEdliuJYyzrQq3ftR4zD6
         AYskHvXOQO/Z24lvAtfxtxpi4D/RG3yPZVRhN+rLN/3uYjp0qk6vlDzdULZ0xJA++apo
         nL0Z41smURIq6me+NkSkY2HKPRvSFlP17dI8OHDecIYyMOOAmX4fh5yF3Ph6Ac1/PtKG
         riUAQqiEdOpT0GpMkHvWV+yK19pr9wgdIug1H0b59KF4ggoeprYfgaW8XIWdCHvZydCp
         cVHQ==
X-Forwarded-Encrypted: i=1; AL+hErFYkLblj9HhIVzJ324RTy/dOVNevYUVY9ZbAuIbUi6+WXpyzi5BYRtdaNQYHb7T1xEUkyl64y3ZIang6ueb@vger.kernel.org
X-Gm-Message-State: AB4q+uE4/dIx7ERp0YPzUsMa6u1NMnT2wQ+ic8ggLcF7+WOHyKpLjVSb
	lHNHFz1iZ8WrHVn8t3wXdNEPhCbWlfw58M9kxRSXPerh4SNFNZrV1ytOmhagWBrg5BW/3lLymje
	gvRUqUF8eqTXs2v/Cp4nn093hyiHZdrQkpwgMFKKUYaajHWxLgVISfWIeS1h0MSww0cPV
X-Gm-Gg: AZFdTZdHzb4P8INDTsgF0CHM0XzdfRkItWgDkZ8T3QCuMT5qm2W1mbyjNrywaKpWxQM
	yFTtzBQe/AFdAt+vYckug0k0TjccImo2NN+6/NpUXi911imCRC2lfjEoSc525m9vaJxyp2XJv0W
	fJB4qL6WA9TZmK+7poFZkJEy3UYKG/uNsf+1H/2ink4tUiBSf4zUWmh7kxVU6M/VXbHbXZrxauy
	cVRw9o2no1SdHTZMm7eaKnAroRFUpeu9fblTAD+BvVDpLLTsLIjvwE18qQYJn/jxMIbKA8jwswh
	N9OlXYQOJdGvIH1qE1AZuvjcpwHAFq0c7aw7PrWRNELa0hqEvbkS6+IxdVXIuHHGIhCfe6FuJEx
	rGyuh4PBhAa2WTkOdVbUq/uswYDCXAVai87CewTpR8DhlsIZnvXYGOUpCZBJ9B3qhiED5dSTtrl
	+en6WurbrKbIotHggDQiN8rZ+pYfisxfs6C2TjJJ4m6RFUlYTWPSHJdk1PiZPViHbV3jDA8Ye+
X-Received: by 2002:a05:620a:4d82:b0:94b:3ed7:1ffa with SMTP id af79cd13be357-9562c1f055amr1845621285a.51.1798295801718;
        Sat, 26 Dec 2026 06:36:41 -0800 (PST)
X-Received: by 2002:a05:620a:4d82:b0:94b:3ed7:1ffa with SMTP id af79cd13be357-9562c1f055amr1845615485a.51.1798295800833;
        Sat, 26 Dec 2026 06:36:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c772acea14sm7240061fa.17.2026.12.26.06.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 06:36:38 -0800 (PST)
Date: Sat, 26 Dec 2026 16:36:36 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jessica.zhang@oss.qualcomm.com>,
        Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Douglas Anderson <dianders@chromium.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/msm/dp: support eDP panels and bridges without
 aux-bus
Message-ID: <yghepb7qnxun2aczhyxzovzdneacmbkwynugr5tkzdkt4awo3b@dg7exhmtrmeo>
References: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
 <20261225233127.23390-3-gianfranco.mariotti94@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225233127.23390-3-gianfranco.mariotti94@gmail.com>
X-Authority-Analysis: v=2.4 cv=T/8Z3PKQ c=1 sm=1 tr=0 ts=6b2fd0fb cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8
 a=G1alKJOWjTlATDDixKoA:9 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1OCBTYWx0ZWRfX9r93juha50sI
 uKp70Gg4iT+63A+mxAz+eLrgmup0gipgo3+9gthhPSCaspAG47xa071wp9HUEIyo093bw/trpKe
 RxfKlw9VJdco4yu5kxbbn22yVOI13R4l7eiWLhfqN4KE+xEoAlxsZHR/W5tnMBILWxjIpPOjMt6
 wTtxSj89OTTjY8PwbMM0hRuIrWHzplfr7Dt3BOPNr8n+n/7XN9jhRO/pNusdk4hg1SxS2SxePGd
 UO6VeN/cwQyvnZ+0vv9uL/iHu3HrbPQw2w68kxmtzmRZ4+5nKop1KWL2F7bYDqCzYG4hACe2pAx
 sER4JDuaOkNDkVjkwNn7LBRn5uuG7/ZaNWMEg0gyytgc8b8BF7gfka+sr/PpRiyjg/lZ3o/VJqS
 Z93W1yNrnxUU51L+cwMT2hhCDlIE8SJjshIopeEknT3BSRkvJ2S1TuKsCENhlw79UUoMDkOebx/
 IxnbdI3a4dGpAi44VvQ==
X-Proofpoint-GUID: p8HX9kYRJokR4ixxTxioP5VcNKfMzo6k
X-Proofpoint-ORIG-GUID: p8HX9kYRJokR4ixxTxioP5VcNKfMzo6k
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1OCBTYWx0ZWRfX7J4ErmR7HoA1
 FYy4FDJ7nBi1nQGZxcZbmt06j87na8W6uHKxH2HQp9T6SNQ8DY2+X2O2USKPMB0KgxoLHNxfr45
 5Tf9IyA2QZtqkl4J1wHNsEQS2ucZU2w=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260058

On Sat, Dec 26, 2026 at 12:31:27AM +0100, Gianfranco Mariotti wrote:
> msm_dp_display_get_connector_type() currently treats a controller as eDP
> only when an aux-bus/panel child node is present in DT. Boards that wire
> a non-aux-bus eDP panel or an eDP-to-LVDS bridge (such as nxp-ptn3460)

AUX bus is crucial for eDP functionality. Even PTN3460 has AUX bus
connection (which we don't model in the DT, but see below).

> to port@1 are therefore configured as external DisplayPort: the PHY is
> put in PHY_SUBMODE_DP instead of PHY_SUBMODE_EDP, eDP mode bring-up is
> skipped, and external DP bridge ops are registered instead of
> msm_edp_bridge_ops.
> 
> Check the downstream DT graph from port@1 during probe using
> of_drm_find_panel() and of_drm_find_and_get_bridge(), walking past
> transparent DRM_MODE_CONNECTOR_Unknown bridges (such as the QMP combo
> PHY drm_aux_bridge or redrivers) to find the endpoint connector type
> without allocating a panel_bridge early. Treat DRM_MODE_CONNECTOR_eDP
> and DRM_MODE_CONNECTOR_LVDS endpoints as eDP, and only populate the DP
> AUX bus when an available aux-bus/panel child exists.

From what I can see, the PTN3460 still has an AUX bus connection, but so
do normal DP-via-USB-C connectors. I think instead we need to extend the
bindings to route the AUX bus explicitly in all the cases. It's more
complicated in case of the USB-C connectors since DP AUX bus is no
longer a simple wire-to-wire connection. I will try to give it a
thought.

> 
> Fixes: d8f177ba1b98 ("drm/msm/dp: Add support for determining the eDP/DP mode from DT")
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_display.c | 140 ++++++++++++++++++++++++----
>  1 file changed, 124 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
> index 0fa1bdfc6c59..ada0bbd8b347 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -8,6 +8,7 @@
>  #include <linux/uaccess.h>
>  #include <linux/debugfs.h>
>  #include <linux/component.h>
> +#include <linux/of_graph.h>
>  #include <linux/of_irq.h>
>  #include <linux/phy/phy.h>
>  #include <linux/delay.h>
> @@ -15,6 +16,7 @@
>  #include <drm/display/drm_dp_aux_bus.h>
>  #include <drm/display/drm_hdmi_audio_helper.h>
>  #include <drm/drm_edid.h>
> +#include <drm/drm_panel.h>
>  
>  #include "msm_drv.h"
>  #include "msm_kms.h"
> @@ -1177,23 +1179,127 @@ static int msm_dp_auxbus_done_probe(struct drm_dp_aux *aux)
>  	return msm_dp_display_probe_tail(aux->dev);
>  }
>  
> -static int msm_dp_display_get_connector_type(struct platform_device *pdev,
> -					 const struct msm_dp_desc *desc)
> +static bool msm_dp_display_has_aux_bus_panel(struct device_node *node)
>  {
> -	struct device_node *node = pdev->dev.of_node;
> -	struct device_node *aux_bus = of_get_child_by_name(node, "aux-bus");
> -	struct device_node *panel = of_get_child_by_name(aux_bus, "panel");
> -	int connector_type;
> -
> -	if (panel)
> -		connector_type = DRM_MODE_CONNECTOR_eDP;
> -	else
> -		connector_type = DRM_MODE_SUBCONNECTOR_DisplayPort;
> +	struct device_node *aux_bus;
> +	struct device_node *panel;
>  
> +	/* Match of_dp_aux_populate_bus() availability lookup semantics. */
> +	aux_bus = of_get_child_by_name(node, "aux-bus");
> +	panel = of_get_available_child_by_name(aux_bus, "panel");
>  	of_node_put(panel);
>  	of_node_put(aux_bus);
>  
> -	return connector_type;
> +	return panel;
> +}
> +
> +static int msm_dp_display_get_downstream_type(struct device_node *node)
> +{
> +	struct device_node *prev_node;
> +	struct device_node *remote;
> +	int type = DRM_MODE_CONNECTOR_Unknown;
> +	int hops = 0;
> +
> +	if (!of_graph_is_present(node))
> +		return DRM_MODE_CONNECTOR_Unknown;
> +
> +	remote = of_graph_get_remote_node(node, 1, 0);
> +	if (!remote)
> +		return DRM_MODE_CONNECTOR_Unknown;
> +
> +	prev_node = of_node_get(node);
> +
> +	while (remote) {
> +		struct drm_panel *panel;
> +		struct drm_bridge *bridge;
> +		struct device_node *next_remote;
> +
> +		panel = of_drm_find_panel(remote);
> +		if (!IS_ERR(panel)) {
> +			type = panel->connector_type;
> +			drm_panel_put(panel);
> +			break;
> +		}
> +
> +		bridge = of_drm_find_and_get_bridge(remote);
> +		if (!bridge) {
> +			/*
> +			 * Hop 0 is the controller's direct port@1 target, which
> +			 * devm_drm_of_get_bridge() requires to probe. Beyond
> +			 * hop 0, the preceding bridge is already registered, so
> +			 * an unregistered remote is a passive/non-bridge node.
> +			 */
> +			if (hops == 0)
> +				type = -EPROBE_DEFER;
> +			break;
> +		}
> +
> +		type = bridge->type;
> +		drm_bridge_put(bridge);
> +		if (type != DRM_MODE_CONNECTOR_Unknown)
> +			break;
> +
> +		if (++hops >= 8) {
> +			type = -EINVAL;
> +			break;
> +		}
> +
> +		next_remote = of_graph_get_remote_node(remote, 0, 0);

This might work for some bridges, but not for the other bridges. We
don't have any DT binding requirements common for all bridges.

Moreover, this should be largely unnecessary as the DRM core would
determine the connector's type on its own by looking at the end of the
chain.

For your quest of determining whether to put the DP controller into the
DP or eDP mode, maybe we should stop putting the head in the sand,
define corresponding bus types and use the bus-type property to specify
eDP busses.

> +		if (!next_remote || next_remote == prev_node) {
> +			of_node_put(next_remote);
> +			next_remote = of_graph_get_remote_node(remote, 1, 0);
> +			if (!next_remote || next_remote == prev_node) {
> +				of_node_put(next_remote);
> +				next_remote = of_graph_get_remote_node(remote, 1, -1);
> +			}
> +		}
> +		if (next_remote == prev_node) {
> +			of_node_put(next_remote);
> +			next_remote = NULL;
> +		}
> +
> +		of_node_put(prev_node);
> +		prev_node = remote;
> +		remote = next_remote;
> +	}
> +
> +	of_node_put(remote);
> +	of_node_put(prev_node);
> +
> +	return type;
> +}
> +
> +static int msm_dp_display_setup_connector_type(struct msm_dp_display_private *dp)
> +{
> +	struct platform_device *pdev = dp->msm_dp_display.pdev;
> +	struct device_node *node = pdev->dev.of_node;
> +	int bridge_type;
> +
> +	if (msm_dp_display_has_aux_bus_panel(node)) {
> +		dp->msm_dp_display.connector_type = DRM_MODE_CONNECTOR_eDP;
> +		dp->msm_dp_display.is_edp = true;
> +		return 0;
> +	}
> +
> +	bridge_type = msm_dp_display_get_downstream_type(node);
> +	if (bridge_type < 0)
> +		return dev_err_probe(&pdev->dev, bridge_type,
> +				     "failed to resolve downstream bridge\n");
> +
> +	/*
> +	 * Treat eDP panels and eDP-to-LVDS bridges (e.g. nxp-ptn3460,
> +	 * parade-ps8622) as eDP on the controller side.
> +	 */
> +	if (bridge_type == DRM_MODE_CONNECTOR_eDP ||
> +	    bridge_type == DRM_MODE_CONNECTOR_LVDS) {

Or it can be eDP-to-DSI bridge. Or eDP-to-DSI + DSI-to-HDMI. We should
not be looking at the end of the chain to determine the beginning of the
chain.

> +		dp->msm_dp_display.connector_type = DRM_MODE_CONNECTOR_eDP;
> +		dp->msm_dp_display.is_edp = true;
> +	} else {
> +		dp->msm_dp_display.connector_type = DRM_MODE_CONNECTOR_DisplayPort;
> +		dp->msm_dp_display.is_edp = false;
> +	}
> +
> +	return 0;
>  }
>  
>  static void __iomem *msm_dp_ioremap(struct platform_device *pdev, int idx, size_t *len)
> @@ -1328,12 +1434,13 @@ static int msm_dp_display_probe(struct platform_device *pdev)
>  
>  	dp->msm_dp_display.pdev = pdev;
>  	dp->id = desc->id;
> -	dp->msm_dp_display.connector_type = msm_dp_display_get_connector_type(pdev, desc);
>  	dp->wide_bus_supported = desc->wide_bus_supported;
> -	dp->msm_dp_display.is_edp =
> -		(dp->msm_dp_display.connector_type == DRM_MODE_CONNECTOR_eDP);
>  	dp->hpd_isr_status = 0;
>  
> +	rc = msm_dp_display_setup_connector_type(dp);
> +	if (rc)
> +		return rc;
> +
>  	mutex_init(&dp->plugged_lock);
>  
>  	rc = msm_dp_display_get_io(dp);
> @@ -1361,7 +1468,8 @@ static int msm_dp_display_probe(struct platform_device *pdev)
>  	if (rc)
>  		goto err;
>  
> -	if (dp->msm_dp_display.is_edp) {
> +	if (dp->msm_dp_display.is_edp &&
> +	    msm_dp_display_has_aux_bus_panel(pdev->dev.of_node)) {
>  		rc = devm_of_dp_aux_populate_bus(dp->aux, msm_dp_auxbus_done_probe);
>  		if (rc) {
>  			DRM_ERROR("eDP auxbus population failed, rc=%d\n", rc);
> -- 
> 2.50.1
> 

-- 
With best wishes
Dmitry
