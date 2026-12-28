Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439355;
	b=EC1/Enfch1zdS+pQEL8PgLFERwXHRSFISWOe4iqIYt9RO/9Qo1gWW3NdUxQDNE5NZFkl
	 qDkm0jD/bH5eB2tDWrDsjwtvmtc8uoClG3E7hfWeE64I9Nh+wxluXUvdiX/XT4rwLaWyC
	 jBf7aYt6YVvbdbcDd+CoGvbY8+OlBw/cDamgrJAVxx6hz+FO1wIKWrjro2x37rKF8PaAj
	 jlvoWIbsIg57uiG3UBuG1/oFq1pcd6xiUmAUikRz1L1Oo6ajNt1WfqWohsAOBRhlkgY2c
	 TDeOGN/fnZgq986OkYqhgB9fiGUEPruo635YPnLBY9PlUN0lXJoomu+gxkBGUW0GBDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439355;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7AbSdpWB2RgBDBLuFeYySaCTU++RROOXFvu9oXlVh9k=;
	b=KGXUR0GNZ6+ES3cG9yL+/zCjN5hUbWEPuJYFowo2U9NqG5pJKvT8nVI47L6Ov/pCld80
	 aA692z47lu44oauP4/9tC/9a74rw/4AmUDP8Q+KFr9LbuKez7fNN4Yj6zlzkdR5dh6FZN
	 J5l8Xs+qGuinmz6mALl6hhIykGeA90My0fhjhEcg4cwSUPCtU78SfM0/SlaYxDsXfGIpm
	 NeAzZ/YmSi8ZSE7hVCZq6XAz7IXrW+W5xrHMc/mhfaYFrKunn79VfsH+CJejj+IsLleiX
	 XMLnKw64tC0xazKS9LPzNin+pMGqsH8+SA3bEY/Qj2IYe5YfuvtJX7LMKVLP9az3QKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="lnd01/Gk";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QkmuwGy/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635F9606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 06:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 635F9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lnd01/Gk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QkmuwGy/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS3paEL3817791
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 06:29:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7AbSdpWB2RgBDBLuFeYySaCTU++RROOXFvu9oXlVh9k=; b=lnd01/Gkg12Yh8Va
	Nq9YHy3bwcaMqSoIGGyXKv65XuxV/j7jZkdYeD74Ceo6yzMcx3gMHnriOBkNoUPs
	h/81FWvK11aBeJ/tz1l/2VLdKta76m5MD69I9XEKtfgX25JqtNMkqctz8eaPHIDb
	3uKoBA89L9MbsDZNLTI+JZ6xkEMaoVzWBxq6E5sZNMCeE7fawHJ28yQRHwyxEqqV
	AGqaUC7rV4JuWJhHKnvmZVoVJdHaZdFxY+VN8Cw5FZI2bjxoFMtA3yCi9aVyFvPg
	7ZEt+ytet27DxQopoXZzGRhSFPGhJTXkaZ8RGM2Ho5FI7yzgBcRojbNjA40wsYel
	s8c4Vg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt55ym6ka-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 06:29:14 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so4078277b3a.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 22:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798439353; x=1799044153; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7AbSdpWB2RgBDBLuFeYySaCTU++RROOXFvu9oXlVh9k=;
        b=QkmuwGy/48JumVfoUxdB09128841wMBRXq3N0AnAw+KXnsbuhDVQH5j7d1pMAkon1D
         CWhc8DQPDeLK/dJwf3DMIkdNv0U/B92XvxAaA16v/wTUlBrqopcVLeuJVk+BSyeRYuCx
         cIwgD7DOY3WbljeyWxZPdLNWrjTqy//1/bTvcHImIEpaErKxvuz+Hz2awD/N9vydL4Ha
         gLgF+RDUJ4gRTSenZNQA8wHIH/lJOW2nfqo5oioiXGBxlaF74uqOae0jufvuHDaYIWFm
         +Z1I8HFt1kHFdSaMezQ/+SirsWztaRe1XvT9tRAwxD8iaZsCNgJO2ZwCD/Mohc20onq2
         qRfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798439353; x=1799044153;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AbSdpWB2RgBDBLuFeYySaCTU++RROOXFvu9oXlVh9k=;
        b=EkwN0aeJbE5G9HctGgB69Ju8jLiNQOKbTH8Sf4VyvUt04nA0sH/e1JijTGCJ0iW9DE
         rZCej0AMvzHukGSdBtPGIQbm8NXOql3P6i8TaJuZPSZFbc+suZ4GJtw/wVOK9S3fHsM6
         j3vEm4F9cNZsaWTEIQPf/mLAZgd1uamt9Ap0xp+y6cS5Dwl5ywMLX43yNBDqhbkb7F7A
         BkTvtE9IkU3WXN8lOSqzHbTYOivGJc5WUaOS2Quf5jPexmlKVuOkv4SAveyXoEsRpR0b
         Am9Pk/9PsrcIuxTDjLdBnhDY5PoSWUWQI4dOdx25JUZ1UVAtJCh5pd3Alhi7ViEJoeOo
         gBjg==
X-Gm-Message-State: AB4q+uHVtFXxMnxP/AFjcrpWtGyQ6CxYH5MRQ/mu0v8ScUf7j2GQRDKU
	wiLFXwltbDPjyp3WO2bwLGRxcU7ad0+WdRwFZQB/8AsZ9ERIwG3JALvG6jFTIHJg1ad9wnr03cZ
	tRq65+EaNUN/c1x/fFBvq7wk8baDAdolOUnOvb21ru8XvvExIi3cRdQE9YLh8AT1ok+sv
X-Gm-Gg: AZFdTZcplX54FUyEy4eUk5xHAaytacSfUsfXYQhAuKSBCTRAb37VPSwBGX9JnLPeriT
	u7RsyJt35HrDyjpuoA93Tu546cMaLBJ9q2C2CmGE8caWvWH0lcjVU8IG/ORkTYk7eZp8tczIRTR
	PVS+/gT961rvuulsbeusJJhMYChjrWxMJlAUQrtM2B04nNref7U9walgo+wAhV0VTizNCiJj+1r
	qBRieIJ2lgNOINej11E1TmJzIETKFsF6x7jA38+tHaU/rjqDp1XJMSaPOKUnciRZ/DpHrhsRVgD
	QnS2bMZ/0zt+BdhmscSrDtVYrXKboCIGc0T8Bl6hHNXMgRbEf41dP+ftvqhkc9eUZfgJ9AlWPt8
	zDESkjcMXs/y991OFmca76sSwsGKA+NlqqfwTaazKG3fuzKW2yamPf1eNKQhmQah59IfqQ1S4dF
	1qawKaOrdmGmZntg==
X-Received: by 2002:a05:6a00:3d55:b0:8f2:288b:5e31 with SMTP id d2e1a72fcca58-8f274dc257cmr14861608b3a.35.1798439353144;
        Sun, 27 Dec 2026 22:29:13 -0800 (PST)
X-Received: by 2002:a05:6a00:3d55:b0:8f2:288b:5e31 with SMTP id d2e1a72fcca58-8f274dc257cmr14861594b3a.35.1798439352691;
        Sun, 27 Dec 2026 22:29:12 -0800 (PST)
Received: from [172.20.10.2] ([223.238.173.212])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626bab2sm19397308b3a.34.2026.12.27.22.29.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 22:29:12 -0800 (PST)
Message-ID: <acaa4ad3-c214-414b-802f-3f9171aa1b11@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 11:59:08 +0530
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
Subject: Re: [PATCH v3] arm64: dts: qcom: shikra: Raise CPU critical trips
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
References: <20261224-shikra_crit_trip-v3-1-6942a4ad5234@oss.qualcomm.com>
 <sashiko-outbox-287205@kernel.org>
Content-Language: en-US
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-287205@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfX9G0Vfnn+r/pm
 psdbP7T5S82mgkaci6YV2TdUZluxbHECNM9Ebpm3woy01kkiwBAVWjjMfQsCCUK1JEZQjxg37zk
 u2KaEh4cvpdNdt9TXo/s7JZQQZh+gn0=
X-Proofpoint-ORIG-GUID: vY4vUP1G2z5ZzB6INr0D5_YUXtbnW-Do
X-Proofpoint-GUID: vY4vUP1G2z5ZzB6INr0D5_YUXtbnW-Do
X-Authority-Analysis: v=2.4 cv=c/Q+0h9l c=1 sm=1 tr=0 ts=6b3201ba cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=XeaSKY+7kKrXejqdByupuA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=W-4vq97FnXmicDQ6cmAA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAyNCBTYWx0ZWRfXxNpXGhw2fHEI
 /3L4YZXwhEPDky62O0HYQCBZ85pce7mjN58ZUmwGwVDt5lU9YdgHT8jfQjQllpOiWX9Em3mgMaf
 MjNy42tv29C/SdXhZg6dvgVSF9S8/wLoOFlM30npcf2E4VGcQ6qPd7i7ifGhbc44q/IlsXpwdSF
 NXHTofDZMW14mUF68zvBsW1cFL5P2a1IiVIyi4xlIswjxH2aGlv8h12zUXXE7PYpOzS4GQb8kg/
 8JmDhHpT6eoy0YlUl3jgqpS39GldV3jFk13OYiFrXzsSp0Lv3mlyT2Vrw7Yx2F2ZIkrtGnAixAZ
 1Ag0OaF10tZ+vG1kFXlBtgAQp0Jxja7nTwj+fj9d4kYCEupngsYzPNpOE6NozHnLe5Qn8gEg3KP
 Hkg94i1nCcAcfVOP6C3g2ozCSCI4AXORXd8WKZQ3rH52Z8oqUCzF+Z8XYBLs2yYL6cpQNmzSg2C
 UcerwP48zbB5/IMCoYQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 clxscore=1015 impostorscore=0
 spamscore=0 phishscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280024



On 12/24/2026 4:13 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: qcom: shikra: missing Fixes trailer for critical
>    trip fix
> --
> 
> commit 7afef4c7b601f11cde94365a00fa7e1bb956280d
> Author: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
> 
>> arm64: dts: qcom: shikra: Raise CPU critical trips
>>
>> Shikra CPU thermal protection is split across firmware, Linux and
>> hardware. Firmware owns the CPU and CPUSS mitigation steps at 115 C and
>> 117 C, while hardware shutdown remains the last-resort cutoff at 120 C.
>>
>> The platform thermal design leaves Linux as the graceful software shutdown
>> path at 118 C. Keeping the CPU and CPUSS critical trips at 115 C makes
>> Linux treat the first firmware mitigation point as fatal and can shut the
>> system down before firmware completes its mitigation sequence.
>>
>> Move the CPU and CPUSS critical trips to the 118 C Linux shutdown
>> threshold so firmware mitigation can run first while Linux still shuts
>> down before the hardware cutoff.
>>
>> Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
> 
> [Severity: Low]
> This looks like a bug fix for the CPU and CPUSS thermal trips introduced
> at 115 C, which can trigger a premature Linux shutdown before firmware
> mitigation completes.  Should this include:

This is not a bug fix, The change is intended to align the Linux 
critical trip with the platform shutdown threshold.

> 
>    Fixes: adf87a37cfc9 ("arm64: dts: qcom: shikra: Enable TSENS and thermal zones")
> 

