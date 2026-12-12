Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117455;
	b=sanfKsgthAGyxxFROIq1hSQzyTdeZM0vi83v/HsaFln1rV5gpRL1MhVJBtfGXEh7R6H0
	 +ivXf7268yS6RQmQRTU69rOroqYHimEFdU43jiwBBIxV7PL2hNjegBtn9lcLOpPZzI16b
	 KS3zzP+8fa+4d+h6J9QElKCqRXvxpNUl3Fil5d1SoSYcuIEJ/U+2cyTyRWcVVxxu6Bodn
	 xnZ0q/Z/kh4mXFShqUV1OzaSVwH5I0s3eGjzAk2+ehPOZB6i1G5BjhhOF1b78XSqq3wiH
	 hf1QSwbtoYspZb0rx0auG/xnpyG9ybRYtCwbSgmrLpa3jCluwjV59z99+iLWR7JSyrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117455;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BdV6FA1x5h8wHmp2kU9sbStsMS5WwLvRwHrv7A6LnIs=;
	b=PELWFGPAeTd6/tc14Qks0oLV5y11TjZpvlDSiOFnKaEQFJJAeemoT53QN8bl9sHFuaf8
	 idoehtY4nLjhltm6jtnu2RPdriJQQk26QSZYk3m9oNqcJRgIQfbad8y15S4esmXikHPHO
	 o6dPm7Al1a4XLP+kfNr51emiEqAgdt3J6jAAJ6C1+24+ItPaGlCSzBo+AtreEw2TtN8Cp
	 uUtFrpCRT2AepZ64COVL+/BM/aSl3UZkPaiNeOOITCZLtpSqWiCoGHTLgGOporxtMUhJH
	 alDRPfQg/943mMI4xyEcTYXB/TMAk01OzQviZFf8TbhWEEa2P0jJPu+Ghay23SddlUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KOygjiEe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=isWC0k4x;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADCC606A325
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6ADCC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KOygjiEe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=isWC0k4x
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbYIh2777543
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BdV6FA1x5h8wHmp2kU9sbStsMS5WwLvRwHrv7A6LnIs=; b=KOygjiEekqbfpNIU
	YNhg5+hzzwtDgxGEENzhnxRVJv24HvfJ2brc1wIsUr3RimmewAWfo+yPguS99LP5
	tpFGcjuFMOZ53G0AzOJDiFYI3WiKL73xOVqzdGLqUD8uSI3uZiaoQVyp+MS37vE4
	EqGanMvWJwRe9rlU7dCx86yqoQEkLOPHawOyxHa9Kn/niU7CRPJceTLRPSO8Xrei
	qZJnI2E8y4NO+LAHJ7xB59Vq0D/+XiF4NPkO7xXmPHMf5Moez+ONf7kxT3v81dLM
	Kt/mvMM6V62sDwh+yb1F6aDgFU8RwYD5dxQ02BapXgdTyazxA8sXPLDwiKXBc+87
	Mkrg4A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqsm1v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 23:17:34 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea8213ca4so8412381cf.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 15:17:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117453; x=1797722253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BdV6FA1x5h8wHmp2kU9sbStsMS5WwLvRwHrv7A6LnIs=;
        b=isWC0k4xKxItPtW//kmOOQrFocq/a/hvVIpfZRaUiIwEfJRwoxKPsiSULkLHsvTIva
         PFjFGPWY8bvQ0/1NGFCY5eaLLbccKShJ2nRETkVrCbEGWAkZNjxv0JFi44QeiVhOSZoX
         sTZOYH6dmxLUfIrcqmDyozgcdhFU2K/I9X6JHLQZqUX52ucFJTQdR3xCdg/yw8xLzDXw
         7hROX5dYQZmyfaNmuVxIMbzM2X/0IALiDlImEwJOdUrfITB4yVRaXbQITj96JiLao221
         Z8s7t3s0fNwbfhVLn9nvRzhO6o4S7ZM5/FBbMUvb8WUJsESwpVXZ0zzqRnYVZRqQszdV
         BgpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117453; x=1797722253;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdV6FA1x5h8wHmp2kU9sbStsMS5WwLvRwHrv7A6LnIs=;
        b=XijmkHKvROvGYexsJbAVjTQlvuGyTSvw3A6k7zMt8MWdjPIJFLHXffcGZVYC5PzlKp
         csiDqJtpjzQdIpxRwJVyFcTr5IkyeP7w7URf2kzQ5IPJRt+R+bsuzKR7xnL7KNLJJ658
         LYW03W0aNWr+reU1Y1TV0xM8mrXL9fsTfyf06Y1shE22WK6YCCQhjSZVqWiIejUiN5mO
         aPW2UrLg2NPQnwuLY1I1KE3BFqYjk+4LQvzFnF/ZxN/gJOUx5D165QEXhUfmHOWUaJeb
         KrW1um44aUkkpJulpxxETyXBDSzmJ6pREMfIpvwLXnxmDPb+pITqdR+2m/ZNYwaRFf7o
         ZrnQ==
X-Gm-Message-State: APuU4Z86DuTVgMGZ5dxZpw4FbNrDiR/qmnR4mljmplEmnVzHXP/RI7LG
	LIHAgPaTbY+bBKuptVP1Vivlo9/TwJv6r2JcD06vgH20BYvG/5gsi0IpHgfDJKKc7KeHRP+mS4Q
	J08IxxarIwcamhLtfvJHVnhiCqDRdt3U7zujx7xXaRXcFjEUdGmaYg4FJpiR3AaKiaTT9
X-Gm-Gg: AZFdTZcUnANeXh9s8r2k1M0nV5qt9L0p505wHM+/nSWs0IVCY6vYte0MCdEpqiJJmv2
	U2GA4Tpq1WA402lvbQOaf873p8ywbdok2LiryT6V7F2QOKa238jItbCCZ+U4mpe+XIx89Vw5ihY
	xqJbIfQ9VCcxlZX6XLOeLDDOjP1qSFYihmeF3nz0v3SWEMn4bxnMJnItwUEecullPVT7wRCytxQ
	a/eL3krZX1unj4l4ggTKfuGA/0x1mc1GY4lXuaHg0QwcF6i/8FtQrljHHc/Nc5ulg5DMWdbd2bl
	20a6jGwp+blZJsJTAeDS1AWKYrjWCklHKAOW76ZzdGuYlfZAky6Kh9vVuWcX8CSHiF/9D1Di4pc
	Gxt0Jk8/6T9saop9D92xtikNHMoGjd9DDDo/DYKz5qSQwJEVDkmIqFp7oD4+gUSbqMoXZW70Jxt
	aCZGC6+dSjEQpvGi+kqDJZ7pFzdRp1djp0tM8xJug8SdojpUl8RBOY7dzPJh9DzQ==
X-Received: by 2002:a05:622a:60f:b0:55d:84ac:5791 with SMTP id d75a77b69052e-55eab5db889mr36472891cf.62.1797117453460;
        Sat, 12 Dec 2026 15:17:33 -0800 (PST)
X-Received: by 2002:a05:622a:60f:b0:55d:84ac:5791 with SMTP id d75a77b69052e-55eab5db889mr36472511cf.62.1797117452943;
        Sat, 12 Dec 2026 15:17:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:30 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Arpit Saini <arpit.saini@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        mahadevan.p@oss.qualcomm.com, rajeevny@qti.qualcomm.com
Subject: Re: [PATCH] drm/msm/dsi: fix AHB clock staying enabled across suspend
Date: Sun, 13 Dec 2026 01:17:24 +0200
Message-ID: <179711279339.3092400.2861362503203561022.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261006-dsi-ahb-clk-suspend-fix-v1-1-67da848e1b0a@oss.qualcomm.com>
References: <20261006-dsi-ahb-clk-suspend-fix-v1-1-67da848e1b0a@oss.qualcomm.com>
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
X-Proofpoint-GUID: qfrtbSKK42BsNLGxD80qSItvayoHFizb
X-Proofpoint-ORIG-GUID: qfrtbSKK42BsNLGxD80qSItvayoHFizb
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1dd60e cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=e5mUnYsNAAAA:8
 a=1S5FFZvSzEafHnh2aA4A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX7d/WRWFvoVkd
 h+GWBjvDxILaoM4HhdaIEm+iERadw6dqgzAQY3VngRe3NoMrbqbCoLc3b8F/vMYGnPVYvsxA03F
 +sMiQNWnK3Tc0NRQQGXhWxSilWa26ng=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX3Z23RJmXFNNC
 UrAAXWWGcOIZxXVXz9CbmABZjsbreFn3TQs4n0tES5j7oWUxgLSxixCLxODSXvoWopjmutA6CPi
 x62frYipvzz41uptmTbVuFaPxh/1iUjgCpjNKaR9BVN1grqoc/I2AyHqxWjChC5F3f7b3QGvWlu
 gDpkUalMyAAVArB3whXl7qV8TEO0/9HdAzmisRHpjbm9WL8f/uoxcAb5LbWOMKOyAALP/KR6ho/
 FrbyxgWAUWwU2nLV101eJBWHLoHoMcedF4CcMRJEMKw5ZjRmOAPoeYdnJpx6HW11k/ONt4lW48+
 dOg3L8CRTXYcN5zPug/CwNs2JC102h3Q5pJSfR3qBxuw+YHyxjrtPO0Zz5KEQmEG1cE8ApyTcyW
 VcvDRwVoMvaPgrDFBrhv0sMLarPvpM1eZM+1X2OrfrNw6kNVQYE6AwDfoIiMkCSaya2j0gW3Pa8
 LeyR7d0AQWPjv3TCOwQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 06 Oct 2026 18:43:53 +0530, Arpit Saini wrote:
> pm_clk_suspend()/resume() only call clk_disable()/clk_enable() for the
> AHB ("iface") clock, never clk_unprepare(), so prepare_count never
> reaches 0. The clock (and its source) stays reported as enabled
> through s2idle suspend even though the display stack is fully
> suspended:
> 
>   disp_cc_mdss_ahb_clk [19200000] ->
>     disp_cc_mdss_ahb_clk_src [19200000] ->
>     bi_tcxo [19200000] -> xo-board [76800000]
>   disp_cc_mdss_ahb_clk_src [19200000] ->
>     bi_tcxo [19200000] -> xo-board [76800000]
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dsi: fix AHB clock staying enabled across suspend
      https://gitlab.freedesktop.org/lumag/msm/-/commit/5d803e181196

Best regards,
-- 
With best wishes
Dmitry


