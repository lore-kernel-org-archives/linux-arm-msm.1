Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199182;
	b=tDFx6gro/74QqEPlbjp/oFqSM3Dg6H69DYqMemmTNFQogPrTDPspGlwvV3CcCtW5GOm8
	 ZzxfDAVJrpL8ti527+fEsdC/7z0Tam6tXngF/4j2NsFWeUqD5a+VT5wFbFesqbxI0TsE8
	 TVzOQJmtJ5C/ajiRh8WnTetTnbRxlo6iyXaLcu1tg2/oihxF/Xd/xxq1P+PIP+buN+1T6
	 zLhgl8Hn4q8HesJ7uRk4o7dLQqrLiwjjN0bkBps7ealeDf0Ht7ZlMn8EldV+8Xv4eNBrp
	 ObcyqnLkEHt3v4dgQ9s11tlIvqN37Pa/TbfA5Mvaa8TQlt2uRN1TTyjvCuzH7ZnVIpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=;
	b=hAdeNkLQLpsQsxVA9nQ6OtWoA4lV7qCgFvJ/jGNLCeeiyEO3gnD82ADKKwpLGbdnE1xw
	 CNVj6UMKjRoZB37yUz9x0oIIwlpfWV1PDa565KyF/CHLjo1PV/UMo2VuATm1hgObbJobZ
	 CoK7C6pNiZvZ5+9wh59WSQjhrw2BJn2J9JbWFn1RdPZFI68GUVJuauJJEJqZhqemI2HwT
	 o/+4pDufeGUP3ThQiErctS6nU+ypPkW6FR17Q6e41qeL2sVAnixK8ocQuF3eam7u7FlES
	 rug3BEtNIyCmxjJe71uG5BieI3w7E+j2MfGw+6D3z8WZAUCLNhzJXl63Ki9ExYmJ88w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b019weUv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jc1M917E;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7671A606A325
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 08:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7671A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b019weUv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jc1M917E
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pedA4111531
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 08:13:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=; b=b019weUvoirnqbyZ
	KArXCeykTWOLrv4XUnMG4YGY324NNqqpvCCoL8Xt4HZRI8u2eEazf3tDO0ikQnPB
	FENE2phpKVRGh7CClle/T0nqjIrEhuzoiNhcpHQWt2S5z9Rxa6zRm4ydV5Ccg6O6
	pDjouf523fRCkWyWcPtL9PR+5YzDNE1C4tOu3ZJtzMtGpRSu27TCzL4vO4vdlVEU
	6gQbDmnR4BTAbQBoNtdzJ7kADVEli6iXqa3Kbcc8kenALGMlACS7oQBKZ9bSCd1E
	OGshrmZMpEtfNiMKW43fLQYu32YoFAif945dyAqgoPuCiB1OhEnY0oGHicX19u6W
	bEsG0A==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vk845-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 08:13:01 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd3b9e70f88so7956800a12.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 00:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796199181; x=1796803981; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=;
        b=jc1M917ERB4O36Wr0s7BXuSKrxoMZBDB56NwsbmR3x/s+w1M2/+wFVcvq+j6G9Bctd
         uecPntTjt4Z7bbyYQBWnDfP+1NWBozj1G2J0r6sBAE3JDNTdBarq3JJWC3hRKbcUe+34
         dlSGe+XBkhYALqQcIod/KCaEV2QhwWTNSMqh6Q86Gd9NROntga57KznL1tCVICIjCwbg
         nj1wpKELLaazoaoo+cLo7sb0bFbfmriJwMJsqk/i2dOBdgnz3KIYKDofM7lvjC8wiD2u
         VnievZxgwIR3q55iqWm5wz9cscjerrWyY4vzIh9yHe8aRnX+FutIPVQsvuqVYtZMZ2nZ
         UTPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199181; x=1796803981;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esHBfF6NQraPnjlW+NwAj6Apq8c2uTfPKdcmKsk296k=;
        b=IlumBUdtuQwjXPgCtHyxZrX6L7JYY6nTNBxzeVuvZrDJxYgGL8ABxv90pFbmt575+v
         nBtyVwv3zYx66XhaQdKoFQCFyNjQ7buLDO/CLCNVeHO23iR9WzU357nl6Hj/1O1+qoz/
         Ce1rb0PwmZlVADmP2TfSVt68rnNuy5J6PjpxNuVb6cCK2kc2ZVTt3qeZXON3m8W/ByFV
         5MTP+S2xnKxRzF5FsmA5mQjfNG0EhJ7km24TVWUPizhHBl6Id067OJqJdHcDO8f5ymFt
         pHGSFp+XZj6OB1xgarE17xOWQsTgc/ZNMf0/34I3wKkV4P2WvHFa6H9mB9Xpc9B28fjI
         8RAQ==
X-Forwarded-Encrypted: i=1; AL+hErF8cmQDn+bhDkflJspu0yIwZVO3r2npjRheuf1f5R4g9SQKhL7OAywq2Kje0n8DJU7tJHuWa6/L13LNFO7/@vger.kernel.org
X-Gm-Message-State: APuU4Z85uMnPUbTpdZoakrLpSCyiQqglKq9Bx9jCYZkU4eYFblrt0qx0
	tHa+9Qn7Czxn80/iX6lcAPyWB0j9Zmb5AdLCH19YTAqkB72kIH26Pu297ezImYqD//OFacWFmXO
	ntCLMquqrPHFiWMjyZnbOmQDPMISwNFk11fFWadYgB4ew+OK9pX4o+9pav+crQHisHVwx
X-Gm-Gg: AZFdTZfJD/nRhDH0q55ZdU9gkehN0EBHjpo+eI6QRYZmDml1K7ndBcNIWNVFIsx1FKT
	avgXWKm5QqASCh9n/EbGFwHunYCXQ3jG5VDzZ3DmSIs21ah1nu0nawxRkJ5OBF6BRB1rFO4tAjx
	yCuxTkVrrVJ1vYXS21ZN3WHQl5vNQbPvHJXRdUinPeZQcWy7w7z1WRd1sbYWp3IViBKlK0gttUF
	PbmTdsAToM2N9wGplgQqW37QfSYYxMArrSJswt+du+8SfdZuKeU7OQ+k50dhXwH+PwiVLr1snPl
	6uqbglot6I0xJzy051E2riyoJ8Ie281sAZjrE6I8NbsOncmZjkH57ltb2bohmJRmBfGAB/6qUuW
	24Rx1Q18SSZY6iiI94Euj1N8bdnGF4+1MKsfyKTwYrsGUUsssAT7+38TS5hwrY3hkGeuTkgsR7U
	Kl
X-Received: by 2002:a05:6300:614a:b0:3fb:5869:81f3 with SMTP id adf61e73a8af0-4014ca44550mr45151392637.25.1796199181022;
        Wed, 02 Dec 2026 00:13:01 -0800 (PST)
X-Received: by 2002:a05:6300:614a:b0:3fb:5869:81f3 with SMTP id adf61e73a8af0-4014ca44550mr45151368637.25.1796199180584;
        Wed, 02 Dec 2026 00:13:00 -0800 (PST)
Received: from [10.206.111.19] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm21135607b3a.14.2026.12.02.00.12.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:13:00 -0800 (PST)
Message-ID: <e9b28e74-660f-418a-a71c-0841cc096646@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:42:54 +0530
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
Subject: Re: [PATCH v4 2/5] phy: qcom-mipi-csi2: Make OPP table optional
To: Bryan O'Donoghue <bod@kernel.org>,
        Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        gjorgji.rosikopulos@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        jigarkumar.zala@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Suresh Vankadara <svankada@qti.qualcomm.com>
References: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
 <CEfsiZFUiloKILrW63RgsDfwprRErwejn7pqfQvljSDMB2Gd7W_3-lwJciZwouH_pie9mj0TruYa-i_WuMw5Tw==@protonmail.internalid>
 <20261201210207.1049452-3-anusha.nandi@oss.qualcomm.com>
 <84c49f80-d7b2-40ba-bd39-ec209a1c431d@kernel.org>
Content-Language: en-US
From: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
In-Reply-To: <84c49f80-d7b2-40ba-bd39-ec209a1c431d@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfX+Q5RsVLglE5q
 LzNoxFBGcIopvyz4WWvSqN/1cxXEmudtXdOUiricbYVHhLKrMBNDw/5dJrG3VZopmQKQyIqlL+f
 adhf+YeEG6EMzh9MLBrvo8hJllJOWEv/h76P87KPabXE4huA9L/08oGoP4xGES0qnfVba5xUpYJ
 BJtKaziLCTssVzLilJVuiil4+aUxSuv9NkLxGOwFmUNEFSYoWet3EAeCEwbk2fFMzYdkQz6sRMA
 yr4LB+fUR+uJyXt+F/vsCHitMqgR1OOjHi7N0sc6ey5hzPyufb0S1mOkDrWePT92MnxspDfo/Ns
 qOZeeqoAbRuLnyTbmLXCdrU40/pYjnglAPupyutXnwK+LdUubJcZwS+OVwrc/lyenBGFtw9EJNn
 aPWgYuRSrykaiF0STrHLahAKBkft/WbJpAO8wFx3sMeupS3Vm9Dplu7/JtWrkGmRLKwE56nQ7L7
 4roZvd39WmUOpYylhHg==
X-Proofpoint-ORIG-GUID: HaLeSyYX1MA9mKV74QEUbfHPd2gAwaBC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMiBTYWx0ZWRfXyouyjXQLZ9bT
 +rLUcj2eKABJJmiG+hNhHVT77J3dfmUM94o53rQvSVB/SoBoPtn8REZfX6fd8DTurDFB4q8pW13
 aJrQBLjYJI0hmWekwFYpUXaDSU97X6s=
X-Proofpoint-GUID: HaLeSyYX1MA9mKV74QEUbfHPd2gAwaBC
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fd30d cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=uMP0J9TOaaoaFXW3yGkA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020032



On 02-12-2026 10:25, Bryan O'Donoghue wrote:
>> Not every SoC the generic MIPI CSI2 PHY driver supports needs an OPP
>> table: a CSIPHY with only a single, unscaled power-domain has no
>> performance state to vote on, so running its "core" clock through
>> the OPP framework buys nothing over a plain clk_set_rate(). Add a
>> no_opp flag to struct mipi_csi2phy_soc_cfg and skip
>> devm_pm_opp_set_clkname()/devm_pm_opp_of_add_table() in probe() and
>> the OPP/performance-state handling in
>> phy_qcom_mipi_csi2_set_clock_rates() when it's set, falling back to
>> clk_round_rate()/clk_set_rate() on the timer clock only.
> 
> There should definitely be a CX and MX rail for this hardware.

I checked: Lemans has both MXC and MMCX rails.
-- 
Regards,
Nihal Kumar Gupta

