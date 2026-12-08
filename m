Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728431;
	b=x84YyD8Lm3DillnfGDQ4yuGn3xDW/8EIb4LCX1spHGnz32TpdJY4P5IGNyD0IneChBvA
	 Pgfj+EvRSZoV8626QV4w5OpV4ZgoQO5+HVOWmDHS5xosT/PKy2zY7PSGEgSBsON89Kuop
	 3JX7rg8jV7IJ13fc28jWK83MgrM5/6jGQ69NnziGaUi2E7tVohuBlNA/ACG1FvGdmigKv
	 ZYOGyiNTbSLR5mXtUJHTXwCZnO4AhbKKz3yGemuzwcs0of2XibwauyCwIt1amH3Sl7egt
	 FJlh9izxKFpFpAOwIEakdLidulJGC+VkSSnILw8xxqEeDEaDVH6ZR72ZAk9c54mtm3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728431;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QdB9QpRgEe/gbHCAxx7rpg6vfoZqzmiMFcxfvoZ1Has=;
	b=WHjqc8TUk4ycQy2Aeyg2gVxn7Yj/HDSnarAtqMvwh7/ITjuDL1b7JLclX/KSe2/hHRlq
	 afNLa+7LIY9rKEjBJjkL+XDY3NaY94bV7SrwMpB1jxZcO6i1Ej4O+Fy7NA8jm2IALbW6r
	 VuSIvSsxWXLgYi47qtR+EY/SY/tyeaxgK5JTQAbaVINYvUBza50cSId0R+Ux7ZqP0vU7a
	 RpgOTD+BoXEJ4k+U4pMnvtPWOCHqBu5TNqfWUi6nkMgwrKb6LmPtBTAxwrZu1k2+zelQs
	 GXlB22j018cqIVefZHVtUzBazSSvNkzNeV4aQkAJpjf/tD/ihRkU4/3aztjRKcGn0Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AwQrNkzE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T363P75B;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FDA7606A333
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 11:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FDA7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AwQrNkzE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T363P75B
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B85owtU956424
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 11:13:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=QdB9QpRgEe/gbHCAxx7rpg6v
	foZqzmiMFcxfvoZ1Has=; b=AwQrNkzEthrbAuQeOPBni5wM9Ytc0OoZDUbMLj5t
	rkUdmJRdW56ZJg10JCd/VreX8GSUNzwUtGYFzPZbUOWm73nLSvORR+enZmxGL08S
	4jSiVf3xZWIrMBH2v6P7P4yRRP40eeR74WMJWGkd97ZZbRoBLb44CaHMTnVSzuyQ
	YlUGLKxOAUNFbduhEumlQ+j7buehQLj/x+lKGuu71w3CbcieeOpkQH8j1cVJMA8J
	D5YCpPK0Yj7n9trvvFF0Ky8S0cTu80DIbsyWBKN1Yp3N/2FFUZ1hsplyKCOlLOMW
	VAYiBjSnqdiPorwXynPZ0H/PAFzfXgFwQ8SkBrtN/31xHQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hcttqg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 11:13:49 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99e0e6de971so930034241.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 03:13:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796728429; x=1797333229; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QdB9QpRgEe/gbHCAxx7rpg6vfoZqzmiMFcxfvoZ1Has=;
        b=T363P75BsYyPxt8Q41/4+kShab3iHmu7r9vrmc5rQAnt9YRN0kxp+7rsHPw3jpbvtS
         +ISv8EDC+d9bQxbOKtWlmPt92yqiqJI1WGulTugp4lab2kmXFtmkZS3+nSiqfyocLnL9
         qtMC3tZK8/0fs0yvP9rcP4Jb6Ny/NDNQKmkYXpbMVrjgmXO4MZSFRpuGr/XVzcWKQ3aA
         pOpYOvHDtWH9+1GZsyTVSAufMGfKdoTo/xGKRD0DAZ0BHkqaP7n6gVfx1mAdnU1XXjmT
         Ew5v57DTxUlcDYlvVclxYesI7X8Fc+8nowJGuAW3fJl3pzl9ryOlCeHtQq3+YTpoisx+
         uahA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796728429; x=1797333229;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QdB9QpRgEe/gbHCAxx7rpg6vfoZqzmiMFcxfvoZ1Has=;
        b=hX5IzFJ07zJtQm0Smao82ouZDLiTCBUItA8L8WEE2IqRF5mVHQDfb61hbFzmXbKRsn
         FVvetQQd+/mlcspl4NYN4o2mX9yNY8e/ag9x5819g02fxPRsIKR1CDBcCVEkyYyhicmW
         sigdTz62eL+590zbq3AGtQAzkJv22TXVRnaDspF+4W1CkuPtSHU8iu4PpF94JMCIZ0/M
         SPOjE8UX9WJEmd7tjAVID9mLrjrgemWNIbQR+8/tC28neZDX/4JUDhYmkZMSMREKHfGC
         oM/zAjAtivr0/hY3cRmIUq4MgI5uuvPTqbScXcbX0+1wY7eRfW/tERpOz7YJjDcqeB0f
         rRLw==
X-Forwarded-Encrypted: i=1; AL+hErFlvw6y3CfkH43UtqGTsD2eiz0PvKZhzy6DWr1UTUooXMkbg/4kdcvmLtqb9LKDO8L3Tkqwcn51q0OaMEkJ@vger.kernel.org
X-Gm-Message-State: AB4q+uFhfjjO++bvHE1wYejTJjFF4jGppry05pkoywCxBTYm3jBJvOdZ
	hkeOIXZbe6XbtmzDsGzdtsZN8e7QTfM7lK/UBxek1kPuKkXyJnrVy1eK57wQWn4OGmfFErvdjU2
	+9F7r3zCOVqfgSNSc2Yo5UE5esWgB/IX76oaSf/YqoXwdwO3gLt+06A1UpYgaJ//WFTVr
X-Gm-Gg: AZFdTZc2YZ0nLuEMxRrHN6GsqrGTzSbTNIFUag259xu3UjAMfsCdnLHdj/33G/xudRQ
	GNmIGLZ4dN8JJYVcLUaN8QeF/Hf9wSj+rMKuc4NJk/zLJs918h1Sr/jfIb5I4kcGvH1Yo11nDFj
	eZt6LjN07wryHSRBkTF2QAO+y3FUj/acZnprBfcAHF/tQHFr48laZk4bdoNeqEyi4b3h0j8GVhS
	/mXHruY0sX/18FB7WNijqGhsJv1SsXZRjYaB3LM+Y1ys7QIjctyQ96Jp0jpI6Q8dKp9Phims926
	gWju/pd0qHneLnFi+UU5nJHWH5ufPbw86Ci9bMRNY9cxL6P1alqpmOtj8VTj4pyMZOKhp3Xowtl
	112/EF1e3ji6rqCHiH6SRMmZA87XHht4qD6rPt71qX8nKLojRDXwycOLSauEisg==
X-Received: by 2002:a05:6102:26d1:b0:7d2:cddd:935a with SMTP id ada2fe7eead31-7daec8043aemr10844500137.16.1796728428494;
        Tue, 08 Dec 2026 03:13:48 -0800 (PST)
X-Received: by 2002:a05:6102:26d1:b0:7d2:cddd:935a with SMTP id ada2fe7eead31-7daec8043aemr10844474137.16.1796728427850;
        Tue, 08 Dec 2026 03:13:47 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41e27sm29537560f8f.21.2026.12.08.03.13.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:13:47 -0800 (PST)
Date: Tue, 8 Dec 2026 13:13:45 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jie Gan <jie.gan@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/4] arm64: dts: qcom: glymur: Add CoreSight nodes for
 APSS debug block
Message-ID: <sjcxygmg6sejidin252s63pmxts6ncup2t2vk6vjj3acizzix2@ctxawxk2o7ss>
References: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-0-4e3f42b072e4@oss.qualcomm.com>
 <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-4-4e3f42b072e4@oss.qualcomm.com>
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
In-Reply-To: <20261208-add-etm-devices-for-multiple-qcom-platforms-v4-4-4e3f42b072e4@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17e66d cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=atQwI5qWBgkD19Wpt5IA:9 a=CjuIK1q_8ugA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: 6IWpSh9UEn0nJu8Vb4Aui8xxr2xOZMlh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX1ZGWTssKiFqS
 3h0i/uEc3RChq6u+plngtQcAvHUnJeldkc6GLpaIpBUc9Gz5DxY2GjJwwbzUknHeZZIlIdHeAre
 yrLMFh9dtpBJTa92gWpsBuer5Wz4fQi5vyot1ZqzKRRD8aJ+eAOziu0t10WAirVEb/JtX9hy4qR
 kSWsBGLnxLD79VD2hWZXHV2S6UtnxXCGlQWsP/U1xNS56g7o4Y5iUkMdjz+FDy9hW2Q55eAo6jK
 Wbc5T/DSRN8VAyBa85/B6YSL+FYWLLK5H2EsPs2U5xwG85RC7aIolqFBvi292ZSeG2Z8PypJy4A
 JVwZ5o99mukjqCA5mP5t1N+UWCnAWo886hA4IMS8i+vLqv5Vhye+wVSPPz6NFX0bejS13oiPuUS
 3KkjZqyIGElfoglYlqob+VTomHdkd0cvaJyl7gTnRC+kG/L13BwZBZRsrlZx8YxNa5eQmzmRKao
 CH3/ZgoQcqfBp5sIsRg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNyBTYWx0ZWRfX91p88nhv0cJ6
 UQK27w54yY+rqh9czyMNnHfWAoJZ3sD8Id9uLnVVOtVT6BW+ZjFq8oytNh4tI55zwFWeu7LbNe/
 p46GlfrAL52dlRRmv09fH4G6T7YQDpI=
X-Proofpoint-GUID: 6IWpSh9UEn0nJu8Vb4Aui8xxr2xOZMlh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080037

On 26-12-08 17:57:06, Jie Gan wrote:
> The APSS debug block is built with CoreSight devices like ETM,
> replicator, funnel and TMC ETF. Add dt nodes for these devices to
> enable ETM trace.
> 
> The replicator, funnel and TMC ETF nodes in this block are physically
> powered by the CPU cluster power rail rather than by a dedicated
> always-on rail. Add a power-domains property referencing the
> corresponding cluster_pdN domain to each of these nodes, so their
> power state is tied to the CPU cluster domain and the runtime PM core
> can power the domain on before the devices are accessed and let it be
> powered off otherwise.
> 
> Mahua is based on glymur but only has 12 CPUs across two clusters
> instead of 18 across three, so delete the ETM and cluster2 CoreSight
> nodes that have no corresponding CPUs on that platform.
> 
> Kalambo is based on Mahua with the first CPU cluster removed, so also
> delete the ETM and cluster0 CoreSight nodes there.
> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
