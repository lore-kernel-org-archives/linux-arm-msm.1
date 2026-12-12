Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117500;
	b=tY8/5KhPo63DuJ/6dt8rVNOLvOidR8KCqw2qCNozwA+IGFCVnNA2JS8rzquRwrrC5u+f
	 diJvV+oswclOJjXD0si6b7O8bbpAObNgjDl539iDrTNQfMZqMOaCGNM37qVl32SudmIIq
	 rPFp723p+nJd/rLG0yGFsXT4Tqzch/YIJFRj6BQqiBngUj+7phCKKpc+XmE2clwlJQjDJ
	 pyFY5HZcS2mLjbxBJvK7nWzCWUTm/7+octR2M/YSxTvhIY/Jz9S6wLm5m3dt/ese5wjnA
	 VXhemnbBpx3oKpKqfnGWK2HPN0FVGUKm5eap1PwcIugRM1IulNNVbgPMmI1N4gojCqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
	b=uzN2IADo+qhKKIei5IGm2a1R5T2eKUsid38FLevW5T0ZJ2d0mlQN+5fVhsn4LCnMSTbv
	 rTPqllLHHK7O1dAJocwCBL2BTranGi8AVmuN64vJ+Kk+HJj/odGM+/CCEOHCp2La+eTem
	 W9HUPrhRYCNcAULBRHEvE6eMJr5mt0d3TIOaOtKtcYARisvmXb7+LrhIl4RDsqPNZ9JGh
	 5i8xzHtiyMteXSKCnCOKjKDyoFbOG86F8DmVe4igsBkXEc/tp/IpGgbAsj6vSOYYvf3QT
	 25yLG08Im0SwWblcd3HMctCOknBIcYxC05inCn9fcEUZeISCLP6XzQBCTiR75Vi2p5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlXxUlni;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eeKfvOIS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D388B606A329
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D388B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlXxUlni;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eeKfvOIS
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbBoM829880
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=; b=ZlXxUlnipGE+6lK/
	PMG+aj1O0Gffh6SIsQMvjMpcsx1jRro4D+qCTd75otKYLF5/gaC/fJtge+f2Mkvl
	zGQPTPWdqEpPKI/GGOtbKn0sVtORdq+Erp3W93nA5bRvmnCZ8XIqO+ddomdFBytp
	gsgwuGKJ/oSAlXoAcpSNVvGeTPeYE8qgO5fE8r5ldRpHE5+8KSczO0JZDxo3i1/2
	ACSmrzWm8AuCOA0T64/1Fhn6wYSJBdSkNSVdO2yfhYUv8APEXR2ORpxzHSTBO1N+
	mDhFywVg9Rp/X7uYwBBTOhBdNlmy73qcFYPzWiEnQ66ZxmPEBS0XxXq0+1uiSw0M
	L79rFQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh9nqq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:18:18 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d32f54d21so39974161cf.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117498; x=1797722298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
        b=eeKfvOIS4o91K3bPoGrXq7lvsHh8lwHTVaXH8GRte4HTRZvY1/RH8kJkfE0zUUSqLY
         4dIvKwsegK/LdJEMRNUKNLqFrBh4HGBSqXoN7yplb2il7YCtigJN1sfQvpFiE3Z0D7jC
         Cqr6zQqkBRTE2p6uQRA9lTnnuIT5CysibgVayGXcyo446gbUaKMSLLtUJ/R6KuY429y8
         S1bK/JVkF09kzIw4WtPSOsJwn2ddzvcDHmaPz52bqHAEezG1SKVW8P6gWWeCHEipH9hC
         mAi3txSBlALSXXmDsrY6770SfVBWwA2HDXXbJJ9KiTTaxgl27gZiG2lXEGnrU6wQtLvO
         tjbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117498; x=1797722298;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qqk0b1WA0wsY4CvxUayIp5m3D7m09Y+/JSBMjOJ7UEk=;
        b=RtaPwS/WZcXaU82J7OJjrnWrrTAxezwY0KL0b8G/XqdT5EeRObT28oi8de4SCsHgnM
         xJkhuA5S8Or8T3n/JsTNxuuS2t5tdBpXqjYVbB+ZD3uW2ZlApWzy4rQO11VY3oajTzsW
         xOVTugw4Z4Yy5x0M8swQ4SjRwJMA6Ae+oeDHRjo19y5hHrhLY5Md3ScqzitSHMYnjfYi
         uBccjh/HKh7Gkli+bhhe0KYGIpqD9kOGwgZ/K1bucfuy3RNeoiRhZ6U2X2qvWf4NqFMu
         SbKaSdw/C5rEKzhO7ny7CUV8CpvqDmTmhNd3B3mIuFP0aO9eeIQMrt7sa9ZL5vFbyhOl
         geOg==
X-Forwarded-Encrypted: i=1; AL+hErGCJkOR1azJXMq9jQMLHN4uO5UwkA+PBFNBZskohLaA27juWllkGm+xuwVCGjZmtTRvgPWxDevTqNW4qTkK@vger.kernel.org
X-Gm-Message-State: APuU4Z/wWFLhEocuVqWNhEIGlDEpOUymdN2hp93WYzyGC61bOiQsyjdM
	OO0409EXrIu8WbcN3h9pGGkiOC2ATpxnuX14CQy9biHbPtpKlIk99g5qbdNYThZcSnXpL79eC1D
	PohsRQX4pEtNsdx0+3ftbaeMztcq/jMfT5oKuyjDnooHY+ZsSZhyL9duAMaJjLxPomYxa
X-Gm-Gg: AZFdTZeIPfn2N7z6wmkoOCkXxwBPNUGlLQD1Mi4lY0dWRcOZTEFcjtdVEqy3S+7W9Zd
	HT11wX/mGFQofprKxpoVWDqwIowNrcguP1D9t8zhTP7RqF8qasGfdjTsEu9bmWanK86l6pk+wdA
	C+R8w1QtQ82TJrsx8riZ6kZ2/w9ct2LGFiaFJymQMAs/nOPx1OMs/NfVamEayjjznQGOaXtnoXz
	Jwwlx0IRHiYYu1YL9rz0W938WtNJuILeaECfLNnkXHZFH45HJs9u6PPolVVQSIH4QspW8vkGLsR
	hFnv27Lq8Q/KlLqexfZom4kaCt6gj9uTb6jHnaLWj7km2buF7DHe2ikBIhix/feUKLAFE+suisM
	kQjYSE4x65WX3enXXJlHHIrAQ+iU4DDQLd5QitZEryNWpKxiJG35rOS0+Z+gCrSL3nRG23LuINZ
	G2RLUQB1CR5DUcOx8QgM2hAxNUnKeFznN+hj46aDUwtLvLSgs8MoHv16NTAhqHEw==
X-Received: by 2002:a05:622a:1b8d:b0:534:8eb0:3158 with SMTP id d75a77b69052e-55eab4d1ecemr39004521cf.5.1797117498346;
        Sat, 12 Dec 2026 15:18:18 -0800 (PST)
X-Received: by 2002:a05:622a:1b8d:b0:534:8eb0:3158 with SMTP id d75a77b69052e-55eab4d1ecemr39004001cf.5.1797117497879;
        Sat, 12 Dec 2026 15:18:17 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        Muzaffer Kadir <muzafferkadir@mainlining.org>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v9 0/8] Add Initial Support For MSM8952, Add General Mobile Shamrock
Date: Sun, 13 Dec 2026 01:17:40 +0200
Message-ID: <179711279315.3092400.272934749394255256.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX2FvuIOVf/Hlg
 NtuhTtTOgJy+Up/qHqUYOybZkzzKOTe0XKmc34fLVs0XbcjdTOad/wGV0tvwCY3HKDeNdmYZ5a5
 oXO9y7TwkAeKMhiyMopZRgxCYHmPWUUzhl4IPmKK7nSIVsgGCyJWriSFUMt9jIFQH9JKQTyLCFb
 gHb9xa4LNnqVNUnQPXFmy2NRnj2R6p+gFz8Jcb6EY9A/Zh6PJQT82GLEyIRl36HI/lLwopeNjMM
 mkanvGz4Bry9lRU3lvW78rngq2isKnqMY38tHOU+3XqCJR2mNQuD6HcRHydTUCSSjGquCI7xMDV
 VP0f/POHjDnQxL/LudAm22S4KLPYiXIIIW+WOKpr4ztmQVEm8qNwyBsjio4ohq29fuqYo9FgodR
 TDcJCTAZktFMvittTkwMKFh3R6rKBYvnfvdklQ1isWXOh3mR5exS7+Vjna/q1iXbCMvDNlHDK55
 bZj8hGJmyyBjxeEgPug==
X-Proofpoint-GUID: F9LvB4RNnJdw_J8Tr7TpAsmAuPgQ9CV-
X-Proofpoint-ORIG-GUID: F9LvB4RNnJdw_J8Tr7TpAsmAuPgQ9CV-
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1dd63a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=e5mUnYsNAAAA:8
 a=wl9-AYqYUya4xyHZhrgA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX5IWYV9sp79hG
 KtDvVaKppCrikdyqbtuLKqM3PfMmBUxnExR4eTmABeV/11ABcJeDJd/kwhUVDL8z+QxofPx8v4I
 IRU53Ez+hWL9uqHmThbOXLOKguz+/t0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 01 Dec 2026 22:43:42 +0300, Muzaffer Kadir wrote:
> MSM8952 is a SoC with 8 core cpu and Adreno 405 gpu.
> 
> Ported without uart connection. ramoops and usb
> mainly used to debug.
> USB is not enabled in this series because it
> depends on the not yet upstreamed (and not developed by me)
> pmi8950_smbcharger.
> 
> [...]

Applied to msm-next, thanks!

[5/8] dt-bindings: display: msm: dsi-controller-main: Add MSM8952 compatible
      https://gitlab.freedesktop.org/lumag/msm/-/commit/203c14dbcfc1

Best regards,
-- 
With best wishes
Dmitry


