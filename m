Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255437;
	b=EbBBQ+QO2VSdt/TL38ZVD2qnEGver1ppqx+wFTVvxOooyp2+FBI8iPe3+aa4t2uq1USM
	 qYCKlHPMQ6PK6b5CN9Tz8GbwjloOE0btjWX+STLVDyoCf05Ru7n8HrDZIXi/Rj+xtS1et
	 zm537zQxQ+5nE3y/puL26H0BjqRqu3zpsQTtFqL4+kNyAKwIBnzgzATDcf/QvJ4X+a4oo
	 /gy1JyDN7Vu1vmKG/hYPtzFk4A4x14peeMpMY5pPndgPy7bW8O7NXLug82UdTVa/TpTQU
	 YkYPfxZPUHQ5ZjZ1WSZh/6JTF7mk231QXMpsg1r6yEb8RYTHIx19qWR4UFvxIqENAUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255437;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vSWuwKWym5GLmk43Pu5+x+mP4trHf1e3/nZIzBsh2sU=;
	b=w2Ztnh8PouMNsaEYMkwBR6EpkCdBwdNVRcRe32szmgGJ0uFJxwcTaKf+Ug1eL5nxmkKd
	 ruMN3NEh8581Kyf9ahHPZ9jw36auwIgaJqtzTUFAarMTHgwvsCcFcoqlKAoUTDCNfQFdV
	 Gt+ncTbZLxefb5OhOi5HZVaoB3ndIme6Jbe0f0GJKZJSfuxUCMc6iFX9tYbC5BbrEDVfX
	 2rihuQ9D7GDq92P4zwFDJEixHLwm/oBgQCs6alcUf5T8oEyMsFFzs3R/Nb14oINJ3FmY8
	 zCuyDceregogXk/8WuY3DIG85vky3GbiOhaHtolw29T5msXBLAcUowhLmD/MFeQ6T0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hE+SfB8b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TZb1pp/B";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD94606A681
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD94606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hE+SfB8b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TZb1pp/B
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJHI1197324
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:37:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vSWuwKWym5GLmk43Pu5+x+mP4trHf1e3/nZIzBsh2sU=; b=hE+SfB8baXr6/HD4
	gfP56Ftv4LcDOKqyJjUmkQy7+vqlgHwfQchss0fzsubdYaZmY9A3zTDUfvBFVQo0
	bhjE04I/16XfyRZ2zukoMejhfmxqZZ1R4xDL/m+Pq5pxz8/6bfYZUrWAyC0LeHCR
	nfAq2XQF3bI4sb12f5DDt7U5dWVJwCgCB2JzMLBF/43gjaFrP0qRYANY7lD0Fnkl
	16ijblBdg6faxv2yK3Ps9MFB8ypOSi0jnal0+inIo+q0Oczjgsc5t2bV+xjB++YR
	7eW+UOPzfGJYqNTMjn5d4/dEF9iibAyBzQK3aUq1ck5XnwkbJ05PrhzTozrCRvyl
	a3+2/Q==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8gxj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:37:15 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c97957d83bso73373e0c.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797255435; x=1797860235; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vSWuwKWym5GLmk43Pu5+x+mP4trHf1e3/nZIzBsh2sU=;
        b=TZb1pp/Bj/EKQkzfnQ6ZcNwAFxzN6yhjwqdktf1lc78uN79zjnh/BbgVyV0JquHtJM
         a14TiDrF5b5ZH3Ci0koaVhGLhz7iziWkJIdJqc54t8dc+8fDyAgQ2POfJh0YKXYf/RfP
         yysfGz5DOueCEmZvzACjtegahuChS/HOo27SxD9Dfdq8mjEARLhJrsl/X3F0dVxMtdN/
         TMnxjhmmmhy1GxHMWW5qnz7co077BgMDGSJF4e/qvy9xFrLx98ZA8+2fZGaTBgGdNvK0
         vXZ6cYkjEeP6gJyDz/M2y2OR8VcgqZHxwvE9dY99LRph07yDqFADfnkVeaVqEYWFLI7g
         z7JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797255435; x=1797860235;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vSWuwKWym5GLmk43Pu5+x+mP4trHf1e3/nZIzBsh2sU=;
        b=HIQ7fVDNheP4GwZsXBQakCetWQbC2KnyL9cwsNQ5Ep4qXa0jSeYC+lkm2+qQh5S4ks
         iIaN1Nnvh8MPTQOSB9AAIwx/WQflWXMkic66pxRXkxdMGmoOF2MtovHS1ZbsZTg/u1wZ
         8MCWk4R3l4DOWP9lesXZWVc7wOLUb8n8ZdsMn53D7eB9RvdOdcFkcRWZXpN87LTpwtWv
         rDtItTrZHLyaT8ynRguet+UuU+pvQ1BTn89pr5J+/9HwVBATi2DPKtVj77WkJu/8GX6X
         9dDevSEq0xGHwMbn7an06MyeAg/GdnYZuQVell5r3Gr2yvqLtYZLcA4p8uuoo24DB3TL
         sXpA==
X-Forwarded-Encrypted: i=1; AL+hErGkh8rZOIzd46DLzhT9VGcaVMBSeH63EzbrbokG9TTIvO8Lo84dkPDfNZq5hnIVH0k74f5VhhFoPFIhRknr@vger.kernel.org
X-Gm-Message-State: AB4q+uGIwRqyqZ3CG7IdYT9Ky5Aegsb78T8g93VaLtv7kKtepnwS05PC
	IpkWZRssbT0UYPjP+o3bQGgx3+qHSZphg+4syCBTgCRRQFxUsOUyXMVv218Agi5C/lhZ52zMWzZ
	qTOvliWP+ZXWZBAj7s7PgVfNHO0C/8bVq59qajR/JgkSi1uy4QirDBQzRxGKrB2+Y7rQy
X-Gm-Gg: AZFdTZcRWG1ZGE0ZABWYAb99O0m1fbqn7hsLZ1Ak44JhGrD1nLIg4KBVZwelq8CTOtx
	1F9bNl5NtmPso7ye2Up/8nQDgiGS2ZzaY/8z2rraYh1M0dFBm6HIIwUPnLVXtVlFIFI3Qfnf9tM
	j27uHoEZv/yapoi8/jeiqiVhOEl1ouaOyw8pPM71EgKailywmpM10v/imzI9vDAqJzfwqMp2KPh
	kr/WUO2VHFd8vr8bWG/RcIJsMNNMSJ2foHeCGmJtxszbBv4KbjGUuaIszc8ApmCAc8/BYtaYH9P
	FI4A+dgwNiFWIEWycUygaLj7kRTT86n5nOxSCO1uGSIGpaycPy5KP2WwPuJuFYRC2DBLB/OyYgV
	utRHNPV4pfEmdTcuFGnhUO5Gt09v/NzWsqECmwomzx/b/0/F//pJDFNJmj9R9T/uxysu278U=
X-Received: by 2002:a05:6123:420c:20b0:5f0:3fbb:a905 with SMTP id 71dfb90a1353d-5f17ca23126mr2538193e0c.3.1797255435297;
        Mon, 14 Dec 2026 05:37:15 -0800 (PST)
X-Received: by 2002:a05:6123:420c:20b0:5f0:3fbb:a905 with SMTP id 71dfb90a1353d-5f17ca23126mr2538176e0c.3.1797255434860;
        Mon, 14 Dec 2026 05:37:14 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017f82c4sm175988466b.64.2026.12.14.05.37.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:37:14 -0800 (PST)
Message-ID: <f3aed7aa-57bb-4f54-a795-3e877782fd3c@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:37:10 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/8] drm/msm/hdmi: Split PHY init from power up
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261207-drm-msm-hdmi-eliza-v2-0-844fad3d958d@oss.qualcomm.com>
 <20261207-drm-msm-hdmi-eliza-v2-3-844fad3d958d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-drm-msm-hdmi-eliza-v2-3-844fad3d958d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfXzjg0E6isnOas
 zBK/WxBvINDZkl0/18efbT40bs27Wz7NQVbgdXwqI4Vov/iKk40uhxHjNlIrhytnGiH9TTR0ThH
 A28yKU9ckI2YzQZtJL6oqsvFJQmBxOTjQz4KsvFFi8L7PzSSAKUAi/7AsYIT0tvku1VQQeivLr+
 RYL1alfFEsFWnrCdgUCx5Qn+wlRx3wMWLGXReLhwdU3pO+jzxL2NqRBMu+aJ4xsypcvZ2uUdbsW
 3Z1CJywjZFZJSSFf7VgUHmci9wlCVxKfnI/OMgKCnXoe4ZDaUMzgCi/ytW4QGO3WNeDlqJoqG0R
 QSvQnYuAsAUPUaiYbDQSYH1CiyJr4wTY6HPijDqnfq7VwzrEPyiVA0/sbJ+eE6vJTEifWbsSl4m
 jmtsdktFjDGcIwZnd8PETMi12R1Jnfpi/zE+5iycxGx0lUpfRODQ9XY60qRSl2YS8PHLAsdSURY
 c+zkl4uQXKG+QI6wMuA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX3M7iVxItliWv
 XIJcNoFIJD3kRnTXdghJ6spC6IUz36LdwnW5C9CvjVxPUXHW6RR0vfymIFaTBzeRm7bWRCOQwNn
 /d5VaxHao4rJYRJQ8DAj8L6b+IZmE3w=
X-Proofpoint-ORIG-GUID: 9c4ewDuksJ2ayphManvmbz25EdLkCaWX
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b1ff10b cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=31mwnNr-BUbX82TZ-F4A:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: 9c4ewDuksJ2ayphManvmbz25EdLkCaWX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140053

On 12/7/26 6:00 AM, Krzysztof Kozlowski wrote:
> Future Eliza SoC HDMI PHY and HDMI block require certain clock
> operations, like reparenting pixclok to HDMI PHY PLL, once PHY is
> initialized.  Similarly to what is happening on Qualcomm MSM DSI blocks
> since SM8750.
> 
> Rework and split the HDMI msm_hdmi_power_on() into smaller steps:
> 
> 1. Leave untouched logic related to runtime PM (power on the domain).
>    This is done only once, guarded by "if (hdmi->power_on) {" condition,
> 
> 2. During every msm_hdmi_bridge_atomic_pre_enable(), initialize the HDMI
>    PHY with new msm_hdmi_phy_init() as it was previously powered down.
>    Currently no-op for all the PHYs,
> 
> 3. Similarly, for every enable prepare and set rate of HDMI pixclock
>    (extp_clk).  This will also reparent the pixclock to HDMI PHY PLL
>    later and should happen after the HDMI PHY is initialized (point 2
>    above).
> 
> Commit should have no practical impact on existing devices.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

My LLM suggests the following diff to fix the unbalanced clk
disable after a failed enable:

--- a/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
+++ b/drivers/gpu/drm/msm/hdmi/hdmi_bridge.c
@@ static void msm_hdmi_bridge_atomic_post_disable(struct drm_bridge *bridge,
 	msm_hdmi_set_mode(hdmi, hdmi->hpd_enabled);
 
-	msm_hdmi_phy_powerdown(phy);
-	msm_hdmi_clk_unprepare(bridge);
-	msm_hdmi_phy_deinit(phy);
-
 	if (hdmi->power_on) {
 		hdmi->power_on = false;
+		msm_hdmi_phy_powerdown(phy);
+		msm_hdmi_clk_unprepare(bridge);
+		msm_hdmi_phy_deinit(phy);
+
 		if (hdmi->connector->display_info.is_hdmi)
 			msm_hdmi_audio_update(hdmi);
 		power_off(bridge);

Konrad
