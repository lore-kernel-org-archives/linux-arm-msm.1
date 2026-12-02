Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210451;
	b=H5iD4aV6CCy4uUkHz3NO2WsNSoI9idmZ5zKkDbrDb9qGgnB8+vx+JrJSgaQz8ZA1Og48
	 9Yg2b2w2x+UEsuG576AjFYxD5GUoC/qAOAwUQgi6mOEUmHdJMP7V2Co4tirYfrcUjaq0w
	 DauCJcXLkkF2E3vQoWQl7O59HT6pODAAkG7jdAWPvgR58ZkZtRIDu/9idEYXpog6lNvJz
	 bSFP7QIlQsqd4yJi+tqBh72HzrSSmdX4PrXeGQglpiyHSghWxOEHfp5IAL0FTd7S4cJIQ
	 lCIxA1/FXBB6ixX/AXRaoy84Pcf2R64YUzjwgXGuwKHdW0NSVaAjJlQzHY4ufdkyXYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=msq4wLyZav213NPfiaX8Lb6H9oLWIrG51MZUZdoQAHM=;
	b=tD2wsrtwSj9tymxjp6Qj55RHk54+hROTfy/w53X3IpQWTAoyBIwiWJcTPWFAvFOQvA2+
	 4jp8cGC3pHRebcgvE5mgoau+Yoo/0MCaGCju1Opp2M3M5fr9B88tVNQG1zlGU307Mg9I3
	 DZbXJPCDx8iEzkQz5HN/QaxEuwNWwL2rh1qxxSLqX+ZUjK3+NnCNsiv3AFOrUHhSAIGyC
	 cUVcUexe0VGQYM2x7x3UCzr5OgytNDD+2KBBi3wDnPrVMx4xHpd7sjMDk0J3xwpy4N8qR
	 15BYLxcgXkT4KGnRkO+sWV/bTAi8G0Z4BoFwciK52COXAlf2uFu+61AH07cJEv03sAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWs5mKmg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NSfD2CHO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0793F606A331
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 11:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0793F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NWs5mKmg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NSfD2CHO
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p9rY018888
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 11:20:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	msq4wLyZav213NPfiaX8Lb6H9oLWIrG51MZUZdoQAHM=; b=NWs5mKmgH6xlgZCt
	XJ6LWF57kEgl5E/cQXW8d0yPwm1XQ6I8MCOUtiyw1RjbblWVwSmbFmuE3nTIvQKK
	+wW+H0vfzYZRrVu9dMJXnKPS3pWwzj6RwFc7C3Un82yIvzFOiXRnCslp2jx83mgu
	M1cXFabrUYxRe0APNKfEoP8INbzrBH61r7MByqL+y0ZKqsEF3sLnu6fSpSYXQfZ0
	Vhrj/IY2xKhbPv+cz6fa8X2Z1Fba1CzQMH/WY84P5CBlo9hlr5yKxj1UrcDqg3cR
	7aY9K3YQjfwgTgni3D/rFLw0J9+XZa9qiyc7TD+cxkrhToOJA0LzlFbChXlSZ/Tu
	J+yGrA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0b8x3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 11:20:48 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94964828890so135614885a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 03:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796210447; x=1796815247; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=msq4wLyZav213NPfiaX8Lb6H9oLWIrG51MZUZdoQAHM=;
        b=NSfD2CHOKV5xJo7t99Pkjzk2z71G6Ns9AhQhZ/IBWx5y1dSym4VZ0kBHpm1hLqUtyY
         YDBIrv3xJVW9458TpnoTocP8SKzUAd+6RLfuNQsaGv5dsJcRrkElUX+YWL0dF6Rvd1Ih
         5JoqR8WMw+gHtKrS+k21b3zY442QlocU2hfrvL/GW995IFE1M+4Gvg8RcnwR5tz1PqnU
         qem0Vsv/3n6UqwU5t50lGj2OHjw1pU0mhKeA6N0ygFsJVw1ZOlGavh6DtaHEQlxYLFVh
         7IJUggsfeo6sniMslGf69Tuyo+AvYtreTAUzqgyn8pJBj/Fa6DgwbyXSd5ExSFbWxDvu
         rC3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210447; x=1796815247;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=msq4wLyZav213NPfiaX8Lb6H9oLWIrG51MZUZdoQAHM=;
        b=ACR9AN00lRkZEkv/f+iHkcQoTje4HBdre0wPyVfUEF1i2Gcwcc+w+bYoxxEvtMLIIp
         ntMDnAlBlzICR+O4TbIk4bEvdV0H31HbtU5xtLHR2vzObnpE88z01I5zTLkqCOXimG3O
         cPq4gAaXkiOJct29ey+Vr1sNTMJAm9uNVwTONV9MfKLP920VklMnj0U5+MBV/PC8TVrv
         lGjAeMkYQSVckb+I8OkRbsYXcq0B/sgIJHcK+N6gBd6J0iW9jFUIDwdPYFLlknHbgXKQ
         USfDt96OwuUFqYuFfwyKHXGvLk8heK1tUFtK7kixDLQQ1Oiz0QF/dCaxIJFe3oUpLimZ
         QhPw==
X-Forwarded-Encrypted: i=1; AL+hErHcUNPN7AYSK0xbP9FhgxaO1cOYbIQo2KqxzcDil2TNRnPYGu7B65wIM2X6JfdlxUPVRBwcgAiHoNM/vJDl@vger.kernel.org
X-Gm-Message-State: APuU4Z+3ght1S9BUyNO7lfnmOjDEK8zpCH3FtrUHuO2z8ibDL5HNflKQ
	v8dr0b1lumD1Cw3+z+uiwS25I5NFKTlsyU+a8sCjfnspoVF1HtYgeOwtGgNUMo7xSL4L8Ws8ruw
	LZ0XV6YIkn8BG5Z9Tk13nwXNzLZGoVOVkvxoyJf2g0QwsdqQXX0me5+06Q/SZs4PrnU4+
X-Gm-Gg: AZFdTZeAKhUEYhgegZQ/0gFBK1hEYFsDdyBmqdlgclw0T/R5z47xbqDnx3+p7HUe8MT
	t+MIFiONPXuIOUtH9TrYV8gg5/ZTPCXNCnYezlYeOL9IPfSC1NuUPIxUME/BoRy6/RNqjCjxj+O
	c0eMNTiJAj+ladLquKR/xtWwnrwfdX/a8HD+sXE2nEnFqnwGvUoX9YgYJkqXTMLQNY0vLIBMFTI
	1bxsu+elNNrAb5wM+jkbK/9x+E9qAi4YvjX1os8H8lzXyWD325R5X0AYn5ju4I6+ekgmwXCi+P1
	dJGhK8S78lwvzKpHrgbY6c1BrE+IQGOiZg1utLfQf/GApSt5E9ptmZgm+qYJ6on5ttzDsxZIufk
	0FsVB56Zn05pRH2tNyeu+ubLY0E4xFhCY2yspuYBRPCS0p5XdLqfCV1eyWam73dpRj6eEeg==
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7297702485a.4.1796210446953;
        Wed, 02 Dec 2026 03:20:46 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7297694785a.4.1796210446279;
        Wed, 02 Dec 2026 03:20:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba36e35641sm16270024a12.1.2026.12.02.03.20.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:20:45 -0800 (PST)
Message-ID: <ace21a2a-df5a-4158-b962-9f39fab8aa4f@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 12:20:41 +0100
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
Subject: Re: [PATCH v2 1/3] scsi: ufs: ufs-qcom: Add specified gear support
 for multi gear scaling
To: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        "Martin K. Petersen" <mkp@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Nitin Rawat <nitin.rawat@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, Ziqi Chen <ziqi.chen@oss.qualcomm.com>
References: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-0-e2fe4cbce19d@oss.qualcomm.com>
 <20261202-b4-ufs-qcom-multi-gear-scaling-v2-1-e2fe4cbce19d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202-b4-ufs-qcom-multi-gear-scaling-v2-1-e2fe4cbce19d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX2iJi8rk53u+Q
 HhcwmL5apsQ8RNeXYNXcN81xDhh5rKfsIW9R6A0hSFEsbut94ram8srkz2ynPofya6MfK2Ey3fs
 CWf06na5e5KMCJPfREAsMhAp1O9Iw6CKCmTfXRLN3WeuyG6zg00ONaTWeGXIaPYfP2dmDX+lwNF
 pFGh47cA7dv9ce2qPnVqq/C0/QoDVW6YriByBfq3DCC8PrCw/rAWf96WKLM+fmjjka308zRLL49
 wJVDcpMBFKykGLtefmKiEB2olXYjtf/1Cp+CbgYLIbquS7RwqfDpbwc5ZN92J9vUt7qYQ8dYLK+
 dIUb2aqGms8zYnFP+JUI20owp/s/ZNg89u+xA2Tq/hunNgXUqX32BopQdDsagWCQnMjmtYvjKZ+
 1cGSOlGX4czJggw1tkZ6tglx4wGZYvx+z3IV4XTAIUHFtCMfdW2ijk8ZAtxvXo65tUU/pHsE3gs
 40Ud7ZAMoMVIbACR4Pg==
X-Proofpoint-GUID: qdK3jd2QGqcmuUGCZAy9ku7G08K6fUO2
X-Proofpoint-ORIG-GUID: qdK3jd2QGqcmuUGCZAy9ku7G08K6fUO2
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fff10 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=XYNQBLmXZCThkMBn6D8A:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0NSBTYWx0ZWRfX9g/HOLtlfQK7
 /XA67wmmBz2UT1qTx9Y2x0FhGMYRuoKpZhHfvTJRVpsU/RglZZLnVevhZGbWDai2ImM7Rq/7FI0
 Te9RmLrBmEuIWzOsf4XnCdA+pnXDShk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020045

On 12/2/26 9:14 AM, Giri Prasad Goriparthi wrote:
> The UFS clock frequency and gear speed do not necessarily have a strict
> one-to-one correspondence on all platforms. Introduce a device tree
> based configuration interface that allows specifying the HS gear
> speed for each supported operating frequency via the "opp-level"
> property in the OPP table. When this property is not configured, the
> driver falls back to the default frequency-to-gear mapping table.
> 
> Signed-off-by: Ziqi Chen <ziqi.chen@oss.qualcomm.com>
> Signed-off-by: Nitin Rawat <nitin.rawat@oss.qualcomm.com>
> Signed-off-by: Giri Prasad Goriparthi <giri.goriparthi@oss.qualcomm.com>
> ---
>  drivers/ufs/host/ufs-qcom.c | 24 ++++++++++++++++++++++--
>  1 file changed, 22 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
> index 6afb8498b8c2..cc6380ebb145 100644
> --- a/drivers/ufs/host/ufs-qcom.c
> +++ b/drivers/ufs/host/ufs-qcom.c
> @@ -2506,7 +2506,7 @@ static unsigned long ufs_qcom_opp_freq_to_clk_freq(struct ufs_hba *hba,
>  	bool found = false;
>  
>  	opp = dev_pm_opp_find_freq_exact_indexed(hba->dev, freq, 0, true);
> -	if (IS_ERR(opp)) {
> +	if (IS_ERR_OR_NULL(opp)) {
>  		dev_err(hba->dev, "Failed to find OPP for exact frequency %lu\n", freq);
>  		return 0;
>  	}
> @@ -2535,12 +2535,32 @@ static unsigned long ufs_qcom_opp_freq_to_clk_freq(struct ufs_hba *hba,
>  
>  static u32 ufs_qcom_freq_to_gear_speed(struct ufs_hba *hba, unsigned long freq)
>  {
> -	u32 gear = UFS_HS_DONT_CHANGE;
>  	unsigned long unipro_freq;
> +	struct dev_pm_opp *opp;
> +	u32 gear = UFS_HS_DONT_CHANGE;

nite: spurious reshuffling

Konrad
