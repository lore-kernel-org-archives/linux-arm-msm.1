Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798293417;
	b=cnrwQM9K+sdrx4VmZ0GfSe/iSQP20fC6RtG3OnUNWR0JhAC2ksa5iY3b7yFHjqIkuqVA
	 b2mOUCNd0GqaLsNc1v5gxjO2LOHtMn03yr7yLCxHvfpTnSICr7Dhz8nAn68nXTTex53Ny
	 QxzDNli0iKuCPX5KsL8dph99isBPj+B82vnN2qEsfLnCDSSVw1d7Puq9EiodVrm0znDEa
	 PMWBKa73wIneJeVKmuGNvbG9HjGENyPQ45yok5Q43FgseGjJUe29I/Am/BWEsrcdDXu6F
	 ixFq8yP2yuMuFukyGT2f1q73wh9q05swSIVxVc4o2Rhuq9SycVAddXCMPigUQZLeOXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798293417;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9BF/jqtm9hIUyx/TkteQctF2pz5Ufh6FTSCwIm/Brq0=;
	b=UU6hbIWGzROTRTvqngRgksA0xX4Sim92cLrhlewPVBJMgHqAAeqNL9YpxnB8A5quCH9M
	 z1RD9iSxmppqHfNXPoYvcXbrNNTUH1tECOHzUsHOavxggPwO/5pnL6ZUfOGXxlPnfQTnH
	 n9fYfx3v03VsP3VZU4agVDHR9P8zuLVBW2g2bDMbmlO6p8Hf3d9q4Y0NpV8l8esgFhBfl
	 OiB9FzrfqCzZ9yxe57wYf5m2/4+SE7g8BDggk6c7OnRWCSO8HCpnT0PRoSy8Ck1FBgTOw
	 77NohG/a4LcHKMU5qO+M3Dz8dYACApO1OwWfUYsiR5u6Ll1Wyl1yS3VTew5wSjbmEvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATHvhla6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZaZzYs0t;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C59606A31F
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 13:56:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ATHvhla6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZaZzYs0t
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQD6Hc62063546
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 13:56:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=9BF/jqtm9hIUyx/TkteQctF2
	pz5Ufh6FTSCwIm/Brq0=; b=ATHvhla6XL9fGUtpc7TAljcmVvWtodz4MHwqvG1K
	JyFCApKXjR7Vu10DaHwWCef/WuDCtxALZPLBZsUyj2rYYlKFgJ1PsiqkM/cT5bcV
	0XdfkZST6uHtZEOwR7hAT2auruFCf+Rt0IOuhZoz7KAmd6uLn5AoALWkRxSn7PJU
	NfhvJbUIXbqn9nOx3DD6slTR7Xi1OC6twVcFY9GFm9HjtkFJ+Almvx+iWG6dAL7c
	DjE3o7ASlHrXf6/1yKzKkkAY2iDlRgk6gkOI3ihplBAhZhMgwPk3pbc7FsgNmOzr
	BdOM3O8AvqZNTzPbSYdL1VWMSkfulNFQaFGw/SgOUcOXHQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrgvku-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 13:56:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95266775625so830034685a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 05:56:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798293414; x=1798898214; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9BF/jqtm9hIUyx/TkteQctF2pz5Ufh6FTSCwIm/Brq0=;
        b=ZaZzYs0tXCis+pf3lT7iufyimsqiWS/s8rQYtpJDoFqf3HMEYyjt1eNfWCj/fBj3x3
         q6DqBr2fhD9I2ZlP+HxPrCxhs9qMigQaWCb63Vs3vOHAG8nrjDhUUjCOubS2+P4cLNNV
         TDf+Mc5KUqbp9gj1T8yPM7wWVma38s8vlKAAlHDUDu8VnH6ZV5WHa3/5BxZCf2oQ3m1V
         iyynP2KG/P9BmuO4ZBdVrxfY+0in3SAxWCTlFSCRP62n9zak3BYEFEDg3vXpmwqwKWUO
         Kex8umiW2RSmMNvLbo+iUagl/PFBJe85olpnSbi3S4HqEA3NHP9uNNz2zsIWqV3lYAQr
         yMQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798293414; x=1798898214;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9BF/jqtm9hIUyx/TkteQctF2pz5Ufh6FTSCwIm/Brq0=;
        b=t83jAI2h4LtVqjBhql6V+TLgQhB9dmxJdCBgiUHG3khtfyJLrsqZUkICPNB6fXXwdd
         ZVqdJS43FA2t9pWSHmJzmqC703B7nbDKe3m1aXZ6ZpWyRllF/XBXKrO/cgPpLWnZO5v0
         sp7uJukv66OqnNuQfJsLCD6BWhj0dFFFmA+A5Gj8MVwa0CHxw17WtiPm+qoe3ZA8B/Fn
         8WRgiH2fFc955sTY0PkoNVx0q2C3sWg2ph8Ibtd3ek3sT51Rob460kTEMDx90SlTeDch
         YKlarUGY0jVd3QoXWLsvICq6UG2mRNuTB/W1Dx2eZ4fAsOpjud9EO00sN5/61SOUPuMC
         ZCHw==
X-Forwarded-Encrypted: i=1; AL+hErFfvv08L3JrHUD6WTwUGtVao6FHBuR7bAWMKPjj+jHJd/IxrRe2J6BSjqwngxcG9pRU8VWzzFSkmLXrWkt0@vger.kernel.org
X-Gm-Message-State: AB4q+uEDXc3RUF2iGix5LvlT1JUiqIUxYfRUpZbfOE/VUArOycuiUB63
	kldIzdC6lvo3XenPM/I171AFPtZw5vxqnNALRB69aTSBSl0Ge2jfraxyw1rWzNQo5twIY2nQ2rh
	GSk8K5izx0kQFOztz8quGuMXLad3T2LVRj1+5XinxB7TBoIQkXf0OfKgfiltqyvUNo62a
X-Gm-Gg: AZFdTZey5VrX24ly628LK2x6DjLkhJuUXtY6kH/i2UXAXbl7YvLdfubdO3SSx7cQxKk
	3tjUqF4Vxlg9e8jEHaPOfgDhLjCPdCqyJxmaq9ZSjnlKZb/eiRtgeI3xpOnwwVdYQEP2z6eXnvp
	YBEIkft1bf+cnh1C9LMUw+095bTuwquoWsASKl8fdMBxxk/TG4d2I2uhXLL+GhQBbw4X2Hs6z4p
	ttAEHUnydijTLDUk+RRv1hk9+SoNg4AehVQPXh/3ogoJGP54hSjh3dOnWFod/6ZdX7KITsLzhZH
	rql/In6+djrbhpy8+PwT4gSncAQt9E3JS5T/GutpLarlnxT8VfjcdZWMeMnAG5nmcDQp11p0j6n
	bcbo98d88RnFESYhVLjtQiDw+7Ha4JZ65/qVFB4UQkS18Bl6+TRhhpd6graH4aeAkLAnW6NVF8m
	Pv6HR9qmeaUdxEhXBxO5YXCu2gzT/S9++Dokx14JySs/exJC4Wf6+TlWlNpii9LSnNSttTz9ot
X-Received: by 2002:a05:620a:3f97:b0:94c:9738:ee21 with SMTP id af79cd13be357-9562c5d1dc2mr2641421485a.72.1798293414552;
        Sat, 26 Dec 2026 05:56:54 -0800 (PST)
X-Received: by 2002:a05:620a:3f97:b0:94c:9738:ee21 with SMTP id af79cd13be357-9562c5d1dc2mr2641418885a.72.1798293414116;
        Sat, 26 Dec 2026 05:56:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d8c3764fsm1203570e87.20.2026.12.26.05.56.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:56:53 -0800 (PST)
Date: Sat, 26 Dec 2026 15:56:51 +0200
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
Subject: Re: [PATCH 1/2] drm/msm/dp: skip DDC EDID read in HPD path for eDP
Message-ID: <ylp4axuwuzrggdbohedzap2rctdexx7im73lo5iyc7w474vmwp@ntczkuipxcgv>
References: <20261225233127.23390-1-gianfranco.mariotti94@gmail.com>
 <20261225233127.23390-2-gianfranco.mariotti94@gmail.com>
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
In-Reply-To: <20261225233127.23390-2-gianfranco.mariotti94@gmail.com>
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b2fc7a7 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pGLkceISAAAA:8
 a=Drk6YhFRgfwyTDix0FIA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: TxY0KuNncmUhokxBGRzNyBOZHHkUx4zr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA1NSBTYWx0ZWRfX3Z45GCGenWpz
 L3m8qozP4rlRFUrTWGi35BfljVa6pgvZbccgPux5bEdzVkj9Ql8qfiG9eT9wf4u66Fjz8M5Tpao
 IWRopZ7VD2lLqYa/bjqJ0Q5lA0Tbass=
X-Proofpoint-ORIG-GUID: TxY0KuNncmUhokxBGRzNyBOZHHkUx4zr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA1NSBTYWx0ZWRfX7hgVRZKMa4GD
 0ySJP7R2ZkUUcmqmB0pC7RLAKHeUYl9UUJqNkwy6qmEwNtmcA65teZ4vWD/KhDYiXYCMi3uIoAz
 q1gC+3TJe1jAFgNpFbjmrRSUgksLn1aJ6tP2OPS4gfEYilowJ75EoNwDvyHN7lan/DKmeUO0Men
 zus0Gk5RsISt45C4x//cvTHnYxHf+rSG+K4UyAX8rt96SzWq7VDpmnrT4KGJsAcupGnXLx58n99
 Xi2Qan6fGNgMcl1nEt7E+Qo/YwgkBoLORT9SOks9ekBO+DRAWQeBV+ma1CQwIY3Q2+IdOb4fbgS
 Z1EfNhlOQvsNqmFplS0wA5dFn7qHj89O6T5Uj1ohRcF8qnhyMMx6g8925lKAzmUMlVcVlf2G2Z5
 RJQ5+saScgNqf2GSplDRhSZZIsWX20LHR2/zWtJTlF2fe1VOmOhSoz+BB/tJAWmWOcAuYf0F5zH
 VWpw+8O3TpO/ADo1M0g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260055

On Sat, Dec 26, 2026 at 12:31:26AM +0100, Gianfranco Mariotti wrote:
> For eDP outputs (is_edp == true), msm_dp_bridge does not set
> DRM_BRIDGE_OP_EDID or DRM_BRIDGE_OP_MODES; panel modes and
> connector->display_info (bpc, bus formats, and panel quirks) come from
> the downstream panel or bridge driver.
> 
> Since commit 5bea90ad9743 ("drm/msm/dp: switch to struct drm_edid"),
> msm_dp_display_process_hpd_high() unconditionally calls
> drm_edid_read_ddc() and drm_edid_connector_update(). On eDP-to-LVDS
> bridges without an EDID ROM (or with a generic fallback ROM) this
> clobbers connector->display_info right before msm_dp_display_set_mode()
> reads display_info.bpc, and on aux-bus eDP panels it performs a
> redundant AUX EDID read on every modeset.

Could you please rephrase this a bit to emphasize that penel's bridge
driver, a part of the bridge chain, will handle reading the EDID.

> 
> Skip the HPD DDC EDID read, connector update, and EDID-based sink
> request handling when is_edp is set.
> 
> Fixes: 5bea90ad9743 ("drm/msm/dp: switch to struct drm_edid")
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_display.c | 21 ++++++++++++---------
>  1 file changed, 12 insertions(+), 9 deletions(-)
> 
> @@ -307,7 +309,8 @@ static int msm_dp_display_process_hpd_high(struct msm_dp_display_private *dp)
>  	dp->msm_dp_display.psr_supported = dp->panel->psr_cap.version && psr_enabled;
>  
>  	dp->audio_supported = info->has_audio;
> -	msm_dp_panel_handle_sink_request(dp->panel, drm_edid);
> +	if (!dp->msm_dp_display.is_edp)
> +		msm_dp_panel_handle_sink_request(dp->panel, drm_edid);

Why? It looks like a separate issue, which is not covered by the commit
message.

>  
>  	/*
>  	 * set sink to normal operation mode -- D0
> -- 
> 2.50.1
> 

-- 
With best wishes
Dmitry
