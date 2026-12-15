Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320654;
	b=mGivFULUW58FcJJ5+YoNnUmuVfZEn0oU0VFAtvmJ5j1j3gLgUCioZmZ62VTeooplHS2u
	 PTE0ouZUJujZUHixTiCdbQ3Gmsf6fEnUMr3E+4cBMVKbGAtFzZlzd37Q3RBlppUM97S29
	 ChPfCgfBdTuNSPFcF5nkMMAWQW36F5t9eZK8CJNOgjddxU064vIE1aoxM2S7pOcG5COeu
	 IOtr+ovLkFMNF2SKAAXwU6jbg1846g48mDTv00B6EcscGoD0SA2clPoLGUOBHnXBEzyJ4
	 d5U5/hsJfcV0bXHYYenLY4EPocLPcfssKqz/z59le1qxkHTIrVG+jEy/qoG/GMwrNTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320654;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5dWBMprUJjvE/E9egm7LtPkgYh7auiNGDfFgL7c5lnw=;
	b=Fv49nbXbRTDEkfDwxSnqdVj79N1IzsXiulHmFybCf8qF7DIe74v0s/cE9bWWPiQDC+4I
	 j7rXG2pAuP2+3yn7RoV8xmIXXVoadZ2FykySc1N5bbz1KWduPHQapB6DsLKwNlfRpzc9n
	 CA9p+g0hy1mNTrkY4uxywIn92BCc7q6Ged/aTVgOJCV14mIV7WMnglFxiP5ZeIBCCM7Go
	 Bp4kYpr7fYXVaDubxlpOUrQsTCHHwmkRr8CBqE0MBXjgIaTY3YSOgyRxw2mcm1oVSWNqM
	 HerhZt/7DYJeIcoM+5/b5R3dhdhnpDBAqVuGt76yYAjZUhW/sZGxIpyCSCQVZwAAWMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kvdGMrhv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EfmKR8hw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 051D6606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 051D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kvdGMrhv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EfmKR8hw
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cuqi3917746
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:44:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5dWBMprUJjvE/E9egm7LtPkgYh7auiNGDfFgL7c5lnw=; b=kvdGMrhvKWWoqd8O
	Ui2Wd1y9kTeDrSVMysbKBhoJUia8j0T0TixY71Zv2UsYTKEPybS8TuMQP7M+jlfs
	ASW/C9Pa1zAsbMJKErqSvq30ZytcFRfO0Yf2BfkLIRMtc4dwC5gHPZabsrfLcEEe
	TYlohu3o+BLxiIqU8AObZiSAe2OjCmFD+X0gM3GSjTBFw46FPARMYhNhLOFlTi+V
	aOrnaOBJZzK4HYcYSqSp36XbR8MpRyNhQXi503sjRtO5cqs+g9lvxmP18JVEmcGc
	hvkHfy17j+UiOnY/9BvzHe4uBB1RfdbWaMw6hyTCwXgd4jUAG6UoBnSP5i4NGS/R
	Z+vORw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgr0nh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:44:12 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f4d184de76so4771745ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:44:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320652; x=1797925452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5dWBMprUJjvE/E9egm7LtPkgYh7auiNGDfFgL7c5lnw=;
        b=EfmKR8hwWEEyKHRxUizOHj/NXbhtniCLACda2xsiA36k9tI1zRRKP8Fu+Nn04UI0CY
         M6ceoSdQ/a2dp1oxQC5yNTuJW7qhLvZvF/lUyFyI21HP4Q5fns7wjlCcruMhkN5J090k
         2yaP0hq25Xw3F0UV/H1KOsT3GxbfSU8PhlEv9mrZlHr9ponOwcKjrY9d0f9ZC4+SmhKR
         jNC7x7tfUEvdaVZ7Bqv9KSwlJNVChf+kyRXRLddM5eTO3wElw0YrRcbXQgAYL737wYZe
         hQ9PowGwUZmz7j/9m7HcpiQGE+RUoyBiVIh//xqMmhyiEx4ElZPM8YE5lgU6fLvYDsKA
         YEMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320652; x=1797925452;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dWBMprUJjvE/E9egm7LtPkgYh7auiNGDfFgL7c5lnw=;
        b=Yj5Ry7qBl8NreYHMlIdW8diFuxbJjBx6wHwnXJ78Kez8rO8NQJdJWZOiQXL6SrnsFg
         sH13NJdAAYrtcdO63aCkZU0GxZo1QH/c85vR6H1J346Txwa01e1avOzfARDp3s+sBx9w
         74YraF9okLqSr89HxHrxzTrOSx3eNjDwT2jkdBUD9DyMwSO9vgNiN5EkVzoUms/TtYiH
         otcnqnWUpoL5gjkKS3hsOLAu8LoHP90OxrPDboRG7oFpTc9YPSnsaZy7wq3f9+9x0J//
         l9LFhVblsi8sclyIqvUhXRQgt9Nrb5K3edAh/WpDZ7MHEXBeajPOYuEqhoxeLOZzCFkG
         IIVw==
X-Forwarded-Encrypted: i=1; AL+hErEe0necpF+LGx32cgXntDb9BZHW83cdCfqiKcRE55Gnk/WaIbPBfLKf3TK/17pbx/v700+a+07c4gjsobc2@vger.kernel.org
X-Gm-Message-State: AB4q+uG8pB+4pNEReLQgNkHLMLxJ+lLm3Y0d8BashSxcErhTs5wK7MT7
	qlUED0IWHVd1gD3NOz6kEefKVTKD1mZSp6/UXPVYn5wNB1mSFFWcx9u92/gw+y2YjTLp/56kEIy
	gNHdhVU10r93VR+354FbFDrPMGVtkPmkGlUBSommHfMlTQabxvtHKOWNq9Dh75cCBSnfX
X-Gm-Gg: AZFdTZcsF0ou5a5ejmFYq8jvfg2lctRww7XLm/e6tzY7UutJY/Sx+Wr7FpY6X4tmb8U
	QJSH+QO/QwpVy+juUfpatUdpi4yClfSDLDOn8g11D/Vz13GSwParRcIG5WDb4yfi3ROZGDx5yUg
	yI59ifsVWwkkR6zyaHhryCsJxVkFs+wfesi1I/sQiWmbLVLn396vrpbZqLBKEIXltK0qd0Kyla9
	ZwFAIUmz5U1JVQze2FChdVhDCCgUisPNJ22ZDI1NCpQS8+k9O7jN89Fe6pf4j6Xdz2ee1yx5hFT
	i9NAlDLyv9IEw3h7gByUNTC8CskmnG5SMpRXwDJWD5Nks8Cx8AhVjhENSsdaUX0ox278b7lf6zw
	ZLPXiPn/bITctmKf+w4KQCu7EC+sGGtcsTOqZVkS1D6shanWciAMgZQsEOggEbdpRnAxockNeCv
	wv8ROMe5t5JqV7
X-Received: by 2002:a17:903:388d:b0:2ef:ed25:514a with SMTP id d9443c01a7336-2f5047b693emr11455755ad.44.1797320651905;
        Mon, 14 Dec 2026 23:44:11 -0800 (PST)
X-Received: by 2002:a17:903:388d:b0:2ef:ed25:514a with SMTP id d9443c01a7336-2f5047b693emr11455555ad.44.1797320651277;
        Mon, 14 Dec 2026 23:44:11 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563a5sm11533885ad.28.2026.12.14.23.44.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:44:10 -0800 (PST)
Message-ID: <079a65e5-8c1e-40bc-89e5-fd104ffbb871@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:14:06 +0530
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
Subject: Re: [PATCH 03/14] arm64: dts: qcom: eliza: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-4-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-4-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 4xTy5VhRAr78L24AnkRZeQrFT5Ihklhm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX1U646nbhFcKw
 HOR7EXsZT98IDVnHhVFVj2vwRBp49O1T/thd3Aq4l+GvlUvV7z+/V2iir886pfMKB+0WEw04Lgx
 V3PSlHbh6anWA5YA6boFyp8pE2CJqUw=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b20efcc cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX8uy5eFh8boKy
 F9UR3TElUCF9zBaVgAZ+UQSO59C7eRzU3nYT0a19wPQi1fzIt+r7ksETl0wS5fTDkxfu/zbcemO
 Stbos5nYGUWqXqamuzM6eBCccV485XT0v4VbulK1VIc+Xz+mP3TYhfXGrhgO4f+fef+tk2WeIsw
 1kuOZ+sx2Cg5YLqUT2ubIFs3GJ6/wt1FdhQep42iP0rpalMRkU5LwQnAflMA7VCHYxhXAF6z22/
 PREdKcUdqBj0KJVmUgM0FRpfejSRRKulxichwV6YHCpsr89imgn4pgw7t/OCw3AV7B9w8shtXEK
 UyXqYMPXB3AbDZIP28vpk7j8n2Syn+vxK89pCrBl/OLoPdbcSF5ePs9WSJ4qKbvprgH8GT+J3D1
 7kByQtLM6PesHBhdfIkkCh+lYGyyWfp20zOqNjVRKCt6ajjMsU2FRZueYh3Y1ABsWQrwl91fJ02
 0Ak9n5geRHlW17q3oEw==
X-Proofpoint-ORIG-GUID: 4xTy5VhRAr78L24AnkRZeQrFT5Ihklhm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 12d7f2067e9b ("arm64: dts: qcom: eliza: Add FastRPC support")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
