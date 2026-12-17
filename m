Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500358;
	b=rrJI4PoC/kI7XG7jvapoVPGEq7DMpF507owUU/j+OJGf4FtcJW3pvANBMRB0eI26vP46
	 bPfBJ31v95EmdUvfWByKa4w5omz3b9p7JdPMC2xt8PLqcCigFTZT8ckmrJEtd1K5fsGhY
	 i3ukUXD02Z2yccAxF8HxahoanCSCbsM5+JHXfjcnESfPy6c60rY+Ka9CYLln8ZTxVDfTc
	 A5ykGNDnnkv63LZqgD/pyINhoGo1FfwF3MI+VyRmGynQaKGv5AX+bUaL6dIC7bMrzABdp
	 9FYQ6upb6CaSGtSHXAZhVEr2zn4NnBNU9QhcsWJlNuEdoFcUpBVBhiyTPxSxun0Mgrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500358;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZtQYRMXk37iKxevd5qT0VmHC73I1pDJ0S63bWlCaRlQ=;
	b=H0VsFAvdJD43GqpSLjyg7Gh+a2/VmfUJWzyk65qrNJgOqgrcWfRg1dCujIaXJ+XDujy4
	 H3CayoYWSdRi0K5SKUqHiKtQzs9ZOW+m4TBmrx3hSBAENYcUExpocWlf8LDL2/VShz8dm
	 I5+iTBvX8We2MHMYMitXtGHkcG5ZL+G2x/8G9yFSRbVFTfG5IHPuQjOe8AgpM9Ic5tgqG
	 zo1NMMFF9gUrUy7AN3ZuEb342c0zgMtViG+2XsHP/aezYyKhO9/sIoAsJl4VDvyzbRSX9
	 wO09usM6RLJT2KfgZNYpFNxcv72D3HiFSyXW0GVb7Yxwsda2nYkVx84qbyrb4IMi5Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RqHPqFvX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JgiQqPeS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4686E606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4686E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RqHPqFvX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JgiQqPeS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7ci9Q3572124
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:39:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZtQYRMXk37iKxevd5qT0VmHC73I1pDJ0S63bWlCaRlQ=; b=RqHPqFvXH054tD90
	dRBq6irIatrRQae5uPE1auhmBNUIzrEfgPrLCW5E2ebXfGW/rrdJFwaA1amXU8YE
	S12r6Emq626zEuJWl7A7rW4RAhRPEApqb9Gsn0y/31hCo/XIdK3/uBRsPv0oOeHB
	xcEHKelvPDltRaoLdbGrIYRr/agG5QR7LzNh6wPVZAxukV8XKpIJPPB9Xn92mfqw
	rwKYxoxN0alMOEDNVgZCWdCNHbOJVXlPeNKEaG2h7/u3kdQL7nkk6k1vx+yRIyUC
	XLPxVMOAKXRfLLceSfUDqVUuy1tzQ4S+bXMmhAtCZgumh/T1+I7r72GqkNt+W7E6
	zswoxQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01cb7s3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:39:17 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94cb06009daso7140785a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500356; x=1798105156; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZtQYRMXk37iKxevd5qT0VmHC73I1pDJ0S63bWlCaRlQ=;
        b=JgiQqPeSwZEeeG/W6MLuqwkoR+PjiBrxkgBX5sNhwQ0J+6ZuoRs/BbaWxiJq4ZN5M4
         70yQz0wKq85KdiNaMQ3qrLxKb8FwEukP7cXZ0yHDOs8vXI8IYEN3Q+U0rLZLycqSlUMm
         JiF1Qugtcts3rn4BEz1fsDAl3IEadP38aPAM3ygZczV4dnSUE1foxl9MXGeJ+l5qRtoT
         bDqVVsbkxpyEoC4rb6XptCsFbkvPVOlijB03gqM3Fb9GumeSGGi3RSqzuctYkvCuGVhp
         vseSbGjKqkHXWCCJs8dX1nPc74SfbvfV4vqGGEWiGIuDghxCI4EFaNpL6MWWmJHFTFSW
         a6mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500356; x=1798105156;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZtQYRMXk37iKxevd5qT0VmHC73I1pDJ0S63bWlCaRlQ=;
        b=ryRovZ+9r5SFsmHyUB13fnyrSkKKLnjCcsEPPHjhg+q7LNxcRMC8MFilEoN1zg+bwJ
         MmX0B/jS3g/kJn1S0StRIaIVICw2EExcNC4anLChOvKiG+bbmdC7julIqBVQKeh4CFXM
         yowxRSCeQoDv0WfBdVbM1JYl4G/OfwhVvF5HyHGUuumYKSpLm72CsHIvyBxFNBdb7gYx
         xQIgOrabbdoHXbI1Ve1lwHQKYdi1EVb6qV0/GBWNMCao65jbsVTfXg+ATsKWqVocu7Bz
         63lbSOAstZ0PogYkQBPwTrcbNHbfGC/b7CIkP8s0Yfc9f2CdQtnPXooJMjGCBCfcOQ8F
         TEMA==
X-Gm-Message-State: AB4q+uFdaqkzWPSQQ5dA7JJUNvnv099z51/MbrLSS2rwjDTIyAZnwhkS
	UwHoWOIcJ5QoN1Q74zuExHF22UKO/NuCzToUOVfc/iCitBs16zrAvst0iS2C4PKk12u8nZ98dqB
	eMaa6QSqGF4atkx1VDKcL8AB9nRGgNAtUiYzTGlVZtV1RkSoSldnNgckkbaPeMN9b41QX
X-Gm-Gg: AZFdTZcs5duocsC+hFGl/mIKTQtARnSYrDRHbA7QCXkP3BQoGeGAXY4K61ryPVuEdgB
	CqprELfhken82I+tl/RixE+JdHhCwG4C1ZZuWCDy2UOVVh0AgUpzlg5unYa/GakZjenoMVGJv20
	Z3c+0omealsLNRJgRVFOm44ngk+uD0XnXGu8Kb1/XOUhM1BsRIhLCf1Qr3MKYgqYIamZsTVtqAd
	VLn3UFUJuhaRoaOHtaoRcfNJnCxO1oMgXvdj+5xjFvZ9SzAT73RsFZeht2AXi7uBgTHHJzblgkH
	DZW1W1PWCCmzTZqj+gTK39ci/rrTZVKbGJBj6qXAqYJ4PsgK/9aGxMQ+zvSSj3Z0hjDsvzYCofH
	pF+vvBGv4kHiQiHMi/99Y4MtqLH86TtMak/4d8fd7tGCoMdcJal5gYIP6BR4G5wg9wAew83JlWW
	L3MIYstA==
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr168933085a.3.1797500356384;
        Thu, 17 Dec 2026 01:39:16 -0800 (PST)
X-Received: by 2002:a05:620a:8e89:b0:94b:65:7b8 with SMTP id af79cd13be357-94f129af5b1mr168930685a.3.1797500355932;
        Thu, 17 Dec 2026 01:39:15 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm154885966b.64.2026.12.17.01.39.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:39:15 -0800 (PST)
Message-ID: <83438474-0516-421d-879d-f9cb7ad49e97@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:39:13 +0100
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
Subject: Re: [PATCH RESEND v3 4/6] arm64: dts: qcom: sm8250-hdk: Enable the
 PCIe ports
To: ShiTou Hong <redstone.dcity@gmail.com>, andersson@kernel.org,
        konradybcio@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ShiTou Hong <dc_redstone@outlook.com>,
        KancyJoe <kancy2333@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-5-dc_redstone@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214100225.2115624-5-dc_redstone@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: pQAEXz_aR4TyjZOY5aGsPdKYxXIrI85d
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b23adc5 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=UqCG9HQmAAAA:8 a=EUspDBNiAAAA:8 a=UH1h5DlT3M63y5KwZ2QA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX50vD8XxMOn+3
 KWsa4aiN1sm+VS2Icv0m/q8YcOEHvk2fdKlyEkwLqcT60Jyic4yFYwHEO6s2YqQ2HqlZ4/sKAM3
 lSl39+aaNk91kIGH3iYvx8pWFGea2/E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX9ePa85MUet19
 +7dSSnVqv3tGQAewGzD/GaSWUCOINIAwmmSzotf5ARJvtfpGPegFOtED5AFkaIsUa73ESQUKYMA
 bHIQnlJzojETaqbYQ9DGIoEoEMZoWRFVymj6DltfIpW7sHRivRy6ndcSpZ33lGbhZli18KEdjdY
 73JjOsWKicNymAJznmcy06RUkirqyTGO6XIDY9INrFp3RIrvi+/syni/b/mzedRFpsHeL5WkNl5
 D6OWjqepcaMvB3rTezvLhnwMpOpGzj8ukDcxPNUoZR4sGzmRwC6NwHi/88BgFb6NhwDTl/r4TEx
 G4d/+UI165lIa0sxa0MLwGcIa9x7lgfEfQO80Gm64qnhuqA0f1FF3Cjpv+i8KL4oKyYt+aWeXLn
 P3/ucN2vOIpUCiqkckL8ajNVKbJEhacgeBzJqrBYbHbw0nBlnvguDYyUczKV6b6iPC8ppdPxXZD
 H4RubJElXNfPyqRnjwA==
X-Proofpoint-ORIG-GUID: pQAEXz_aR4TyjZOY5aGsPdKYxXIrI85d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On 12/14/26 11:02 AM, ShiTou Hong wrote:
> The sm8250-hdk has 2 PCIe ports which are not enabled in the dts.
> The pcie0 is for the on-board ath11k WiFi/BT module;
> while the pcie2 is for the M.2 connector.
> 
> Add the 3V3 regulator node for pcie2.
> Enable the 2 pcie controllers and phys.
> 
> Co-developed-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
