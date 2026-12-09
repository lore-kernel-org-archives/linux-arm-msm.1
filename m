Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807440;
	b=iVGRtp1M3kngvP8My2mT7L7wnYM0cqek7w0pb3U4Am6op4R9zNNzn70sOIxuJiTU1qYH
	 NYDP5ucUujRDejEnTG7+b4v7ectCPhbyLiWvvs5T6Uh/RLjbUdiZtSnVogOmBovwStNcQ
	 n7Kjv1CrWa61fiyxgsLhuVimv2xA85/s3uh0Qoj/EZAHT9z1dOQ3LIwcWspuagBRFtVTC
	 8Q+FWDdBNYk2JK5L/+pFyMeiklEljiSmfKZxAplAIgxnICLE2cpHEPst2zW1v4QvqezAx
	 BA5uz+GZSlfmaPgQu7TO26uECMBxSlIFEA4pK98iAjHHt2lB4il1lfyMH985oT/P9Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y+HkrPyQ1IZoEaYUYUF2orjKBeJeFbab5wwO7PfylI4=;
	b=XIsaz3uDBjVJ9R+fo68nCYIYoJ2mmidbf12+ANrrsIvocpYj3YU/2kTeTdAuOykI0xWj
	 wkxhGkmcnR8f4k9DCVeze8lVYTosoqcrpmqFmycpcLaSBwMksfqG9ms1sjvGKEAywsK2s
	 cEgI3hXPfuJSwUalSRoiSNqK2KyPKYQCFQJ7OH4azpP+YMioFRaVdgtzmEHT2rJFsSY89
	 kTKEfrYU/mU7Zj9pS5JZLL9gtTPUR3OMiKpmqYWqGDtLVTYCt613VEED2NWn/sWOfC0aa
	 6T8WdznzeLtH0Ze49RCJvQQ8MEg/Mhw8gX3vp+w9WsmQ0NkuZH/zRaU4hBIJ1pXJL1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xp2Bt4k9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4FrDTf2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E26606A33F
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 09:10:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5E26606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xp2Bt4k9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C4FrDTf2
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aaIe709116
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 09:10:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y+HkrPyQ1IZoEaYUYUF2orjKBeJeFbab5wwO7PfylI4=; b=Xp2Bt4k9jpHnrKMC
	BfevGEU4q27xZ0ZPVS+FtRwR4QMIxL9YzgCN5FugfaCyiV9HRfNZ7kXSQ3HP5yrL
	jlJBzKenl7sxojWzV3hZ6YJD3r4vGm+nv260w004JB8/lcN3a5B2YVHjEyEtjT+O
	Rug89HLy1ZVMkxkCGWmQ1cb+eFUvLvm10PXRP0jesa48CqouMKoGO2bLd229ysDC
	VxEF+hRB0IbykWOCzu6OYab/T0snJtySvvC47x74H/B265DSagT8xJbpW0XwJwP1
	xOBRuTF1LiDHlFEt2Ei0867GLb16FtGShE6/vKpUY6gWAcxLAMIQ3iYP77G/hBeG
	K8Wp2g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh92jf5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 09:10:38 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55c4997063aso1653551cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 01:10:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796807438; x=1797412238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y+HkrPyQ1IZoEaYUYUF2orjKBeJeFbab5wwO7PfylI4=;
        b=C4FrDTf2/xgb8dd9tyc1NGJeE2O0lXzxEpVPI1KBfTLK0qXFQpiS4Jm5xBJfc9yi1S
         14rJ3//jdmlvxs77v0Kb/RB+29lUNAEWglo6ZLNWt4EYXAWdgH6JbMM5F3FOh27EZFK+
         uJxSKmVoSFSN8LWwjJ1HxIUNUTUnWdlaglnHRUohThfYYtK8RJ8hHX+KXAGTa+sLPay+
         REjaLwJM2pd/etuuL6lsjGpMK+tHhMFJerYY5LBJfFf9nWQ9w8FuvFx2l5uFIdOWRHfP
         PIPVGF2VbH6Gr9DF691UxDUuqblpHPYCkVSMPE8qzntJjIcemnowKDw2YJtGxhXFUgbT
         Kypg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796807438; x=1797412238;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y+HkrPyQ1IZoEaYUYUF2orjKBeJeFbab5wwO7PfylI4=;
        b=FZh8TU5bzu7UwDX067xjLzXTbVcRtVyut2RTkbN2uW+nXB9ZvX6ZQQK4Tr9oUc3bxn
         fQTaql1Whn3eSnxGu8qF6qRFJcrrgE1h/VOrqEhewWcNLobrr4z0pOA2uoFoMN76kxez
         JxMv6SxPc8to/3aLy8VKmJEJHbb9tVkryYbwRAAd6FzlU84a675Fu2dwnlMarEswoxnv
         s1OTkjRDTKoYTIU+NILGzi1u/KGxn5O6RfJ75a0DYxmy+EZXjPyh/eIiOkdWxupVB3is
         f+wffPxbjQkRouSXbvrXiKNaJ0+FdyXwrGBjZ5/q46C6gbrz6eDOIyWR43WJZaSMqYFa
         gm0w==
X-Gm-Message-State: APuU4Z+ffhIB+P+x/5QQLDvz2hwsw9ZOmFQpLxt0v9+F5digWeWk2OA6
	Zj3hxscS641ZgJnKmmzHFgh1WZOHWp9jsYsOjCnFyuRh2Ue8xfVY5A5GemZsLju9Q1nmp0Q5NP2
	tKOIfDklV2QXGpTlQRvEhAtVQMP3M4kkQj2gVOUMJGes1XBxRv53kAvYcjkn3sJCSQPN3
X-Gm-Gg: AZFdTZfesvG9Yk3qzW959YGewrG7nDWzjdndx5gW5u97aOtCu/IovD3lJYC8XJWDesK
	QJr+WNICCfiMs6/wHOIOMisCsKngKjjlmTTbIZ4E981Eno8DklpiOyeGrm8tV4OaE94oySB+bMj
	wabpz3mFkYGySRNuvOm+7crCNZQqxfTsC/Kc6x5Yh7EAsXW4Wv/cNb1dO3VP9lxjSEmzKZLPezD
	LYXitd8VQIxiF8ccMIQL1slm8+I1i4qijGzG2XVj5BU5imtgMO08CRtZavXDDT+OCu6jh7li1Mm
	jDrPW3TSpC5ZJricJ+jz1tkDt0YLr34ojt1BbD70GEgWIRKLqmOFl4JCV+0o+Aze1I6dOJj7L61
	OxriNFtqDxa+QnynMXfRU6Sr1/nuU/QgdQPnVE3KKYFlI8XdqoBTunJDYHRgHQcBTkOdriA==
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr7380141cf.3.1796807438121;
        Wed, 09 Dec 2026 01:10:38 -0800 (PST)
X-Received: by 2002:a05:622a:e685:b0:54d:2f0d:a83f with SMTP id d75a77b69052e-55e852b08d2mr7379861cf.3.1796807437621;
        Wed, 09 Dec 2026 01:10:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70d5sm60717566b.23.2026.12.09.01.10.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:10:36 -0800 (PST)
Message-ID: <dae1e4b3-4e07-4b9e-b718-b5220212e6ca@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 10:10:33 +0100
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
Subject: Re: [PATCH 1/2] remoteproc: qcom: pas: Vote the SDM660 ADSP's power
 domain while it boots
To: fabricioakio@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <lumag@kernel.org>,
        Martin Botka <martin.botka1@gmail.com>,
        Alexey Minnekhanov <alexeymin@minlexx.ru>
References: <20261125-sdm660-adsp-proxy-rail-v1-0-b91784c69623@gmail.com>
 <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125-sdm660-adsp-proxy-rail-v1-1-b91784c69623@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b191b0e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=JrArOcoNHQKtsS5ItqMA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX105NjuRQRTPr
 zCnlFoS5GaEO2qCaMses8EIr+FbpOD4OkVWd/uGZnLDVy6z1W3PvUVcLjMzn6tNKyT92epZuR1f
 Few88Ebj3y8j4947HzBBFngZ7O73sOcLJQRoRMkLvb2knFGuu8YrZuVmvtCl2k5VIKKbgH7dhAV
 mNmCiNE3WCo691qgkVgJ1N7Ghe6HVOw+e4cugtYXOQbGZJ65mBsdw1TE1OLdDJBTcWU2LOnd+Au
 eXeHt6sTRF8MkZdTCRTRkBVenQF+3HVIOC0O0pM9hf4GRjoK0vAeAXLiBSawt/GnCsJp0BKExdB
 eAS0hUhgniLHQx6kxfGN+cCXMibNYF/IfDOPjva74m9KKF6/clHw2LAXKC+O4hHGBkq0I9IGDuA
 WIX+z3DCHw9UDxL6FjYhTUxvniaXWPG0h2idJeVW10lWsemSBDlxPmx+kd50TPmwzEH9Shxj6US
 FA/JM8JUTfqDLrkzrLA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMyBTYWx0ZWRfX08uZe82M/QPX
 3Hkag9ONUf/p/UmxKp4FnwvS4YpDA3kcwJY4pW28BvJleQXoQcyZfU80YiaOKnUutrgHc+lIxp5
 5wJOsRDgHvuxKexM7RrT2KNe85LvrJg=
X-Proofpoint-ORIG-GUID: NI-KyJLXN_FqmUcxnfjFqNtpbV1jhj1p
X-Proofpoint-GUID: NI-KyJLXN_FqmUcxnfjFqNtpbV1jhj1p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090033

On 11/26/26 3:20 AM, Fabricio Akio via B4 Relay wrote:
> From: Fabricio Akio <fabricioakio@gmail.com>
> 
> The SDM660 ADSP uses adsp_resource_init, which names no proxy power
> domain, so the driver votes no rail for the DSP while it boots. On an
> SDM630 phone the first start after boot succeeds without one; after a
> stop, every later start times out waiting for the DSP.
> 
> Use msm8996_adsp_resource, which differs only in voting the "cx" power
> domain until the DSP signals handover.
> 
> Fixes: a0a77028c85a ("remoteproc: q6v5_pas: Add sdm660 ADSP PIL compatible")
> Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
