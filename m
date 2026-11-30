Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796030600;
	b=mzpCnp2UEtXZnBT0k3tgRbub2YsXBrVzPCJwagvD1N6G/nfntqALoN7WEZh1DPsTFSW+
	 mNeuUWn+1p/2gsYkzmT+AnY8bsnoSU4n3riMTKOp1iyOceatOqug/fAdQ3kvxZ389iPpa
	 CYQdnJQuUZLGBNrfr3uHqpAEykyCW6paLOHzmM1+C3PSUBgTFoPlaEbCsNt3qs35aoLiR
	 8GwHqsGsoQKHUyFJnWlr8cNIjq/RgevlFaXK8PhCynVV3L1vmvfaHp3oNE5SEX0ZfOYgi
	 f27HPdwwjgZ1r6wn1xYkVODA0gLLfi53JAzZuSU7ROKtCvBHQtGRpHlvfQAIFWRI8oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030600;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lvN4LftRH7xXiSNRc8ZKR1lvjIhuBBC/qlVVGCki3m0=;
	b=IvqVnTfzSIrMOpcC+B/5FucsJV1yOarcSEWLFVJ8ehqBGzCK8h8ld8HoIz7eisdaNqGz
	 c/Ux6IbelttQix0AzNwaHYjnLZADt0KIo9Xr2e7Ep2gmgmS2j0bLFaWk/LL4n1+tOyby5
	 AzK+7r/4a2EPlHMrJPISQjbdQxPemUzXNcpTVjfZwVtmerlWflscpUEn6ADHuDWxzMZDR
	 Lpyo0LbU86JXwPk9q5O8sRdY/ThDpZvz2DTZPEPK7iTj5qug1YVbn1ULSKZIEeGy6KrOE
	 dkzBPWrJv5zXvf3GyoZgEnRg489gQO6jev0VAeffSyRmCHjAnIUbgrpEGVh/tLWy9Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KTFJgfGN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=InnfSOde;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74EEA606A32E
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74EEA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KTFJgfGN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=InnfSOde
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU8RcQj2138311
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:23:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lvN4LftRH7xXiSNRc8ZKR1lvjIhuBBC/qlVVGCki3m0=; b=KTFJgfGNlTSIJEZI
	XqkLogaGCDDmZpfFQVxHlsdU36vuHGMexxWeBJR31X0zhUp/JUKgqDd1lD6GNb7T
	jp2nmgIOKvlFg4xgWRUVBpVndV5AG4F3LKSRjGTR5700Sul9r3JApllHMJN/D01Z
	gRyBMwoUC5Sx8NU+NRq2YPI1O402qfKcwf7i9phChYZQFEaA7TbVtXWgtpmMEsH1
	xCD9yUd129Aym/dtnz0Uul1iuc432aZvKHbP4UrWo54Vtz9VuCyXKONOefJutfqE
	4uoZHYsTodS8d5z1KSFLLbxErPiQR89WCyazQV1yhXTaFXB5Zcpn1n83QMhxlUmH
	cDtD9g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndr8d8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:23:19 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f074b87307so69814965ad.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796030599; x=1796635399; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lvN4LftRH7xXiSNRc8ZKR1lvjIhuBBC/qlVVGCki3m0=;
        b=InnfSOdeMhAe3x6EtWvvGeWG01MHfakISDyuvM8it0cJs5BJFCs8vHRdRkXBrkcWQd
         00a/eQiKKVwpd2CjQa9hEYir1JoJy+DxVUJ2X9plsQ042snUn6ppl8lrVyJvKh/+aPag
         TKTS0bURlGkkyjjoPLvRkUopIM/eGjF9c6wPLhBs9XaThV4M5b73UG1mkxAJEaBvpY0P
         rJMviBJ31fR3THLMMS3oSLV34reapEULPMoRMEEnEDjE+9DlJIlzfm+DQOlZqcZLZnJF
         n2h41UVWCHanN2dXdVU2tMTh443Ja9hb1ApM7VokrshFnwmVUKIwIZLGiak0N1y8Sfzd
         RI5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796030599; x=1796635399;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lvN4LftRH7xXiSNRc8ZKR1lvjIhuBBC/qlVVGCki3m0=;
        b=sI6OkSoCctSQTlfsf+LRzZDzV2gvcHSLTMhNIFMRzIUCBo1apVsve83sb1e76lEmL+
         LuKq7qwqpNdlbkii+58PYVvyZZKS21jFmy1VfBrYYV2GtALNHSnGo9j3RgPq92JIFPMb
         kakLXokEoFI7r13DooN35VIT65dpISDzzF8ns7z2kSMHbnJb2B9qVmOq8BlsMLY8vUDh
         M2l7opJdJ3rTIWZKWMHKJ9zL1/Y8n8RKW86zKHwVY5xKLUIIGk8y6O1zA1b4BU1uaqW0
         Pr03EnevIVWqFQRV0evhcZxvkU5poqloiS+GOD+z7cDApX+UKuTT49PSQsZlDgvHt8Qi
         rWFg==
X-Gm-Message-State: APuU4Z+XQeFjA6g8KML8MJ3BYOCUWUK9vR0GXuELcA27y9MlG7YtLf+U
	c4z/kKxzY2IRlkvx/zHhrz6OZv5pV1vL59SkaBe/u7TGKN33dCv8T2oikm4cgFdmkq+M+D43JkI
	oKNCrhFk3rPk+PI0EbOuxPMHmwQSqKmMjyU92DMbWNuIwe8jfky1yzSbt3ZkQj+bbmA/o
X-Gm-Gg: AZFdTZfTG7w7gtHrcP/WMUxE4xbYUOJE1AYUDuA8AfvqDfENMiyQo5V54eJWBGIn2pV
	bMra6LTivgZhz0f0GZ/mU8G+w4jV2rJq2rEIwVfdIbvoEhp5Fv/SIDKNCq9Dvxn3RIX3t4sV7CX
	i6NSn1cKO9dKSI1mGw34+GKLSk5OVg2LimTiKGb++k/kyuPa/yERr7Rv5Y69DqaTJHhwnMtlxV+
	5teLWZ4EDdOxe1HacHOcwQ/Br2s1pXx60CaIZu+WGthe+EmFx3H1ADWN609Eh0sc5unbsREmaQ8
	wfbIvlgmMe9f1gExMzAHEEQtcUtCqi2dVR5gqgyqv3yt5uN7a6xEeVukYCBk6klo7Efk0wC3TkK
	hZcxJrbAS6rlHm5bOwfxeLQg7vbRZFtMkYeAEA5cTcnmr/lDstrTotBGxRICMBdJws0mskobIe2
	h04YpSxbFkxYHN
X-Received: by 2002:a05:6a20:734f:b0:3fb:3355:e440 with SMTP id adf61e73a8af0-4014ea47a6cmr35400496637.74.1796030599229;
        Mon, 30 Nov 2026 01:23:19 -0800 (PST)
X-Received: by 2002:a05:6a20:734f:b0:3fb:3355:e440 with SMTP id adf61e73a8af0-4014ea47a6cmr35400477637.74.1796030598813;
        Mon, 30 Nov 2026 01:23:18 -0800 (PST)
Received: from [10.218.41.37] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ca64ec4b9esm15130696b3a.24.2026.11.30.01.23.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:23:18 -0800 (PST)
Message-ID: <d7848c38-3171-454e-8604-3118b2dbfcb4@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:53:13 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: mahua-qcb: Enable UFS
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        nitin.rawat@oss.qualcomm.com
References: <20261129-mahua-qcb-ufs-changes-v1-1-776a9d69ee64@oss.qualcomm.com>
 <a1be0112-fe1e-4b50-9015-9e28916bd104@oss.qualcomm.com>
Content-Language: en-US
From: Pradeep Pragallapati <pradeep.pragallapati@oss.qualcomm.com>
In-Reply-To: <a1be0112-fe1e-4b50-9015-9e28916bd104@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0d4087 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=865HhE4TUoykTj7WXiMA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: fKHMOPmTjSsQ3VeB4Rz3mPUo__9MQAZ2
X-Proofpoint-ORIG-GUID: fKHMOPmTjSsQ3VeB4Rz3mPUo__9MQAZ2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfX605hfoOWVfsP
 2sd9g9LVsoHrplN5lryrchWKvtB89QRZt4N91L+fKtujwDUa9w8IFOWyTEG6Whstw/+k7nIHj/X
 OFB45NMVZKQyPZPoOJ8gDTBFzbtmvjk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfXwFGLIMYRSHwr
 8ZBWKfWl+Ucs8WswBCbNHO2jHzWXvi1YQ0qcF6IqUSSdvEPHQT0KB3d6VmNeXbMDkuITZrxFt6b
 WV+c0Vmlai1VsYjebXyMywXAC8rjVg4lDg3rnAyvkUDrwAPOC4MkEoEac8E3S1ieWDL4myDzKxE
 FK8IPQ1EiSa4TmUd4u85RQcPMzJNXRjLq+OHWznEXNNU43YkpVd1Qmq1YGK1Y54BPJVn9mIOkPv
 3FDjei8vt/Gmgw31QFBJ93SJKoA2rc/upbEfajiHnfsmgaGDR1oDlsLb/2QAwkWyfYpRY8nueCj
 gzt8uxVihd292tGXxtkyzokcH7ksO52pKWvs7Uo+cnKtiV53ij4zBB5p5ludducGxsIuM3UE3pI
 UjZjO0b4RI4MaVj0u5AIFGC7ia+9RSqPoDn9FTcYTFXvr3KpZyssDAhrU4z041csvlqDGSPox2l
 TbZ5Ht9ZL9KRiSMSANg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300037



On 11/30/2026 1:48 PM, Konrad Dybcio wrote:
> On 11/29/26 9:09 AM, Pradeep P V K wrote:
>> Enable UFS for mahua-qcb board.
>>
>> Signed-off-by: Pradeep P V K <pradeep.pragallapati@oss.qualcomm.com>
>> ---
> 
> Why only on the Mahua QCB specifically?
> 
Initially, the Glymur QCB UFS changes were submitted and merged in glymur-qcb.dts. I didn't want to disturb the existing changes, so I made these changes here.
Since the changes are identical and applicable to both, I will move them to glymur-qcb.dtsi in the next patchset.

> $ head arch/arm64/boot/dts/qcom/mahua-qcb.dts
> // SPDX-License-Identifier: BSD-3-Clause
> /*
>  * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
>  */
> 
> /dts-v1/;
> 
> #include "mahua.dtsi"
> #include "glymur-qcb.dtsi" <----
> 
> 
> Konrad

