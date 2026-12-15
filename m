Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324745;
	b=yWIy15089dOriZ7Pra51aZI3NT/TBTP3AglTtoXzoDAHWAQY6FTd50yRvV9G08zJv2/f
	 6KepZGucHXIsJAb9OUj79t9Mrov0JjbWHJqdKohjIm1GhU8HYSvUnFFwsVvHJzTCBuFzs
	 L5etWfB2TrJax/vEF2e5RQoCOPFqc+y/rAldhAVIQhOIP2+qnH4L/OH+Q3KnLBFq4mcr4
	 CWVdpPWlSIm/ZIbCS2fy0h+MHiAW6MhjZWX13gqtVnYw4uO+8PbjeYvUTLLBVDTQn+ZsP
	 n5tTZ1vI6uNwTEynG2D9+qN1E2GD1OmdZxr2CPOSLHW5NTE/A1zBi6o7QWZaCZT68jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324745;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ggr21Ezm8z/gaZ63sry+A9wIz0f82950d3n8g3E6Jr4=;
	b=PfjSnKm4EkyXCOsyL0uSwe3mnrtpkiMNuIdxXEP74U1k8RKQWEHHJBZwIdBblM+1cVRL
	 auc6MXtc078R0kR7GG7XVZ+r9YzUDAwlXrLnPHWuYOOL7Zt++AytautQNO7jFktM/tPlH
	 ksNXjsP+648y9qIy6fnAaQzsKyDYj19ndenSmPC/jWUEpqEumdqfnRwQI4oYw/NqfPLV+
	 /El7ePfmA2VFJK30BpPjfp/lcQW+KkL9WL7/90us+9oMmaFeN7Towqst8VAp938eKP511
	 MzerOEKcX9zhzO2KgDblENG6N6YUsF5lfBPoQ43C9bAYMZSOwrqA4mdAzb/7W+MY+0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DOT1rATc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihA08Hwv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84F4E606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84F4E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DOT1rATc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ihA08Hwv
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53TDo145010
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:52:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ggr21Ezm8z/gaZ63sry+A9wIz0f82950d3n8g3E6Jr4=; b=DOT1rATc1S7js4NM
	UKuBAdQ9B1rrvMy5GVpQRY6a4830a3ISQsmyI2ybc38bTP85iVfUUfK5tk9cxRoc
	Ch2ax7qJBn1oBzz8+wyR7T8d+FUAIEHjlrdOpDRE+Cv1RWxB2Q81qvXTHfEvIqC1
	8m2nC48nqF3ujohDv11g7kWvtuT46qnpW9qKI5r2gf+PzH8hSizVdCTYo0nAGhoA
	vCRNEfC04plX+gXJjgCsUzqVb1hI9/7h61mNDhapPwDev/S6fpQ34/m8yBnm0hHS
	4wDNRrPWUhIrJHZZP700v7Fr1V59Rv7klu4bqB7FtKygR/wktKD2zKJ4UkFRKJUS
	GVZfEg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mgujv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:52:23 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc507006bso1376121cf.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324743; x=1797929543; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ggr21Ezm8z/gaZ63sry+A9wIz0f82950d3n8g3E6Jr4=;
        b=ihA08HwvAFAfTfxYKFKWcVUbeb79gHCsE1T+UXMwFKkL9EmmDhIEGlG1ueXzmSK4fa
         xQwD4XlN4V3UWHBLxvlP6mlp3Okb3JFEWhkjdi3KR6WuwTeJESK19QXlOXk6Qjs1UuDC
         bLRaOePdDMJRX8r3LKgnytB+ivq66GfsbR9UigXPWdaBXKi0IR53+buJjcG62RjXtNVc
         YKe44jhL1qLu9h/PUktoOdIukdQLH6mcby23+j6b8W0HqVlSZIAhL6dXm7cQnSug6/R+
         7OcRTuhm96leX8fJ5idVSSsaqZnvveHc2xyQoJVo7F4Vx6m2DA6YWsXmn6p30TLKSacD
         PmKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324743; x=1797929543;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ggr21Ezm8z/gaZ63sry+A9wIz0f82950d3n8g3E6Jr4=;
        b=T4gh8gGsrHlQG9txIYybgDBiaTRe33momwrgz5lAQud94mJvMBgbJcN0jwn6jCh17P
         HkqtnnKyy98TRuD6Du3sp09Zi0RwMScLxQpjY7++/0EJ7l1tUXW4LCo7tYFgPutlfqLY
         isMsvDnBI0xJPx8nuN/nJVgaj5kmBtuziJAyMkcAVn53uqHrOxIy02R9QD9+jqCEqb1x
         n3aOgT+4UYA+WYQY63XsDZwPTs7IeD9Zbe8eCWreNeAT2d+vSWEV31++z2+PTEq/yYti
         vzuuUXL0Zj3NIsth2j7PgU1vryRvT8uyUPeo+nF7lUISuvPTiOMOcTTfCQeFrZTumxcF
         h8jg==
X-Forwarded-Encrypted: i=1; AL+hErEJtk/W6RhtUJzvhtSBiisp2vnpMa4RNPAmqIUEX1zRYykGqM+0poQ2m2muyIFgnAGvlSC9lG/rbQXSltoY@vger.kernel.org
X-Gm-Message-State: APuU4Z+wkaBq4xof19WX7BNCTSjZI1+ZR+L3fw9Z0Jh/A98MVPRDbniU
	TVSW1gr4h5YASH2sAk1/xff6JYVrE0ImDafCggX9KsDqgoxVls4Xh4ABzvFk6T8tHGJjxIvNy7w
	lBTeiouW5yOBRbwgb+rlNBZDS2IMnZ0XyP4wRgymXaxtcJQ4ZDlrydvwGhDHuRDAmsSrT
X-Gm-Gg: AZFdTZc/vv3B9cteSuQF3xg89UmcoR6Uu1FXJycdzAByhRfsk0oHLjkMNf1bUc8kTow
	kf3+3j/BcqIld0FmbaRzkoei09Xh+IBQWY+5Z+Z3eJCQiikS2lI89oYzp32E8zn93WznqKmylP9
	VswgyYXODmfJmYtxGeq1IrqeKWuvrL+UkxpWo0FCADE0gGCHwbjDDnAO5c+AwvWAqrCVAWzwwVV
	Hcfsp97n2erjycBn9T9Rn1PGQL3SaNK58DpZodJQGrh0H9C+HPKa2Rr8OELAGqdpZInju6ZVITZ
	Nt+OpFfC/VVRDq+pf6tvreEmQAURALa95okYK4yAyQ+k9VqFz0MNr8y01kjGejiLPuTR6E3tut+
	Qcl8H9vFBcIT1kCm/4D9kt49+KqHbH1ltoLUzYYob76IEM6ahJcqeradeNP6/K7vUdBI+1w8=
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr22818811cf.2.1797324742772;
        Tue, 15 Dec 2026 00:52:22 -0800 (PST)
X-Received: by 2002:a05:622a:17c5:b0:560:32a4:1c46 with SMTP id d75a77b69052e-56032a43d83mr22818551cf.2.1797324742385;
        Tue, 15 Dec 2026 00:52:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm34892066b.7.2026.12.15.00.52.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:52:21 -0800 (PST)
Message-ID: <59c806da-2dfc-4aba-832d-baa455a7b95b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:52:18 +0100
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
Subject: Re: [PATCH v3 04/12] power: supply: qcom_smbx: Stop clearing software
 control select
To: david@ixit.cz, Abel Vesa <abelvesa@kernel.org>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Liam Girdwood
 <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Markus Rathgeb <maggu2810@mailbox.org>, Rob Herring <robh@kernel.org>,
        Robin Snyders <robin@snyders.xyz>, Sebastian Reichel <sre@kernel.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>
Cc: Richard Acayan <mailingradian@gmail.com>,
        Sebastian Reichel <sebastian.reichel@collabora.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261121-pmi8998-vbus-v3-0-91ba2e61a877@ixit.cz>
 <20261121-pmi8998-vbus-v3-4-91ba2e61a877@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261121-pmi8998-vbus-v3-4-91ba2e61a877@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: mIin3iEHWlTTLLweKO22txKSety9ZPyE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX1T5lvXFnZuCf
 IALbnA4hALc6Fv8Yk21of6sXHJIoLp16WoiDCrdpgqUC+HqtwnQ+BQKD855QvyXkyr27k+K4xKP
 ou5cpiXvPKW8fA2f21bNR85M1IFqABw+mvhAsH+m+0iv7XlCbwH2H82uHvMuGoodkYxEYLxrTev
 guRNhq6Vqc4LNqQX77Ue+UHWO4TtmvdMrb75gZAPsDl3kPyNdbRaeTHLKsmiT8TgMpAqGRL2AzA
 +bARoziPXc9HTjNMVSPccxbvlOWnaFT6nvXZxbg33EEviu3+/ao49a+WBAitI2WX3Q3y4ppHD4X
 9RVUbvM3sEjLHEANIDhvbutZn35GRp62Qq0eDOF0BY4RbDsn8uw2o9m5LxZ2ZgtSrpv2V+3oqay
 2VUE2icvJ6ZRf8ii1Jl0gsQzMox93YC1ybbcNV0+ndhNiz255rTEAV3WvqMHd0QYfmm+2R0CKCz
 NuDjmTaRq9UB7UH+YSA==
X-Proofpoint-ORIG-GUID: mIin3iEHWlTTLLweKO22txKSety9ZPyE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX5JkMph3VUlll
 aomS3U/cOmrQf13yP76HyO76um5zSsk7Us/02k3qLFMNUQXomwrz5jyxQgzVzNnYd9VdLSbZoPl
 SLmiP7tMVFOJuvadlDrWp+WlQHk4ras=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20ffc7 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=AfndTa7sbLGRw6YUi0cA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150035

On 11/21/26 11:37 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> Charger should not touch OTG block registers now handled by the vbus
> driver. This change stops clearing OTG_EN_SRC_CFG_BIT (software control
> select).
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
