Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679574;
	b=XBbT6ZNdYVIHFtELhvJepjUS6+uoJrnQt+hrWe6jdq5jvarU/H7+FGRCbu+MXkkn3P3j
	 IcKR/555SWHXTWrTU7yn87DioQ5obQY1MR+J0RNOc89x+N8T00PSYJomEhW2wAnpnlxxc
	 6pVU6J8gWRYHpDkRwgEQcrFV3z/PIx2xFNN7zD3od8yNqaE5p/N6l0D1kfpzRZDZnQw/v
	 caL+Bxh6RO8VYGakQmkza2pYEgL4ryCWowV9GeLLLjzUtwNJjtBd+kmVrK7WPosVh/qrO
	 Dm08/XDznvFKZWMn3+Fp7xtngo61SimbVTyEJWypNp2fEnN+5cc+YorapFbe1uxQTog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679574;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/dpsYOHCPSZ/aZG6mUjUq2VWT2OvTHf23PhPLQzk8FU=;
	b=3A6kQznn9w4eYX0MAP0hcWcz+kkI7k3G/afYIb3w9mHQbsf13Q+p0nYs6g+zUvNCTFPN
	 8APJL1eZwU8pdlNezP48c/LuMEwtQ1zfAcmKs6QWZIBL9CD8qsQPttSjgRbLsxpQcjhHW
	 aEzifjjj9d8N8KlqsSpbF0GS9bSmZG7LKnnzzCdzJZfX5kBffIuLNknzGaEV5VuA7l+dm
	 /hUIaQpY2m2akgaMsouyeA8XNVz0nAvMT8rhCdGHHijVtUk1sMxauLA1gqOyipmG6+y0g
	 UvdpknrxTf+iJkgIXEkisXn4jAeXq2S9KTq5nerD1olt0tTozlWHJeyuSsGemSd0kUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQIo9wZd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="EIC/356E";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBF5606A332
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:26:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACBF5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TQIo9wZd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EIC/356E
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u3gV802303
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:26:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/dpsYOHCPSZ/aZG6mUjUq2VWT2OvTHf23PhPLQzk8FU=; b=TQIo9wZd0BHZNVI/
	TAclIx8HxVrojlTcsjz0B+gRynaK5CtXHDPcdvCXE7dUUtj72cF4bPS47snxrQdb
	KC6Yc/J4EcXbGWrbUhNMeHF30qrdZiXCIGuG+8uQWzEal60Fnvg1p02a3XGlUXl+
	S2eQcQIV65gCaaf+AuZt+NNNv0Ux8wV4c9SzELA8OKnCCyalTiVl+p5K4Gf2ZtUF
	u7kAeEVhrm8f5jGnf2yvnaEDJAk+obs9Bd8iomsxDIBLo1w9IsjRA0CWunGZToh2
	CRHrBLnN054jBqPmka1L5MeBOzKQ457Onxl1TsUS+z1cQxkveuVDnezd7Lx47IGI
	dmLaBw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngx6gy4p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:26:12 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-530cd3dff25so5476421cf.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679572; x=1798284372; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/dpsYOHCPSZ/aZG6mUjUq2VWT2OvTHf23PhPLQzk8FU=;
        b=EIC/356EcxNTyaxmUeClHRODLPbwCsfzL3VzkuRH7l6llYH+MrAL1gi4wBWW1q3BKM
         3R+4W4IS6Bjvx+/yyx7dXCd0ffu5hICKLGWm/LZTORsw16RmFj6XM2CvQ+r3zqq1AGeu
         Mlnrg/p4XTrDWA0l0UVcdpsSus7NRgHxLVWrjdqCa05Tvfu92Mo+QbsEUetpbaMcDI5o
         d92cArr3qul4m9gW0efteaG+vYPmSv8lHRPBZwqs3OCoepzPV6cTAV1uuCx9TEmAAckp
         m7ot8zC2htzaIgsjn2luH0s3h1SbgZD7MoEtJ1SXFSBXoGJgR8WbQU/C7BsN+WzoTzvi
         0vxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679572; x=1798284372;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/dpsYOHCPSZ/aZG6mUjUq2VWT2OvTHf23PhPLQzk8FU=;
        b=1vyDjQ9EtYHx8WLDgOyqR83bcanjqHN6fbOj+2BOEK3oS826NrsynrCTdU1cL1/TDo
         WLP6998rJQefPPZEb+SJ5iM2bDtmR8eYv45c2fbFawBkGVw2AS3oqBzOrYWAxPDxkn9f
         YO8FIupbnY4+S1aoq6K8BQJuRA4uaWbpFLb/XPiv/HMxDNx8AE/ORPTzCwmdQs4rpHKn
         YATpVZGg714edQlgsnWeCyII6EAqRnO1Hxmsa8FvP/7HXs6oDU1YrNZnJnNiUptND4A9
         SVpxuWp3TW0wEdXLFbifvogYiGiDQywHw/PkX/XlGqitimqUgHzIW+HL9ts3Rt438OC1
         +eWA==
X-Gm-Message-State: AB4q+uEIZyU3vYzP9wujSEW9QO7P5OGSHPFf2dNaWkeSAgBduWCdagXJ
	GmTxUdPIorP5nstK8qrW8tsd7RIyR9eGjbKJpR0Ds2Y+KKugf+TPrExx1aQoljifEXVnPxoOBG7
	IiYFNmLy5nd0Rin6Ua2JKVwFh2KYdeg2T59xXsdTjSEaGTu2CBc5bVtfDgPLKQf3Szu2A
X-Gm-Gg: AZFdTZcRNRHWXYsU5Xi+tbCTruGniuz1BdipROMSfpYGJIGYQCtD2lovarhnC6BYgRj
	og6mcFa26Jgt/hRSKPP7UAQnfd5Any1jOR6jC+vcgeoOGpGcIBKeAh22Akntvpz6sXm7/ArHFGI
	JxGwSNVG8n9N0XYr5U4JFjmZJr3H49NPJx0g3odk+Cvfa1BKn580Pv6qP206GztKtCru3Ri0Otc
	wX6HEyjQHPzsMjApyWMuDybjUPF3CfK3vTOu9ufD9k8FYeyL9muwdHr1kPVFeLt/gq0dkV7IcXr
	sN5lJJkPlWixr/nOMBMTjJvXrTxJX1jxsBZNfmXxsc8LHDo2Ba+7JcP9eBzfgFa2qMfCnrvv6tU
	nUyH3n1g7QGxx+79FLzxo6hG+3I+qe38GOtlK0+b9tuxyPs4xfdggDRt1tlqVkgvWCxdru0ktSy
	40Y38obA==
X-Received: by 2002:ac8:74ca:0:b0:560:6fd1:f760 with SMTP id d75a77b69052e-5606fd1fa1fmr7306611cf.0.1797679572061;
        Sat, 19 Dec 2026 03:26:12 -0800 (PST)
X-Received: by 2002:ac8:74ca:0:b0:560:6fd1:f760 with SMTP id d75a77b69052e-5606fd1fa1fmr7306261cf.0.1797679571600;
        Sat, 19 Dec 2026 03:26:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a660d0asm33680366b.83.2026.12.19.03.26.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:26:09 -0800 (PST)
Message-ID: <4899914c-b057-48f2-bfd1-d8b805bcf431@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:26:06 +0100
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
Subject: Re: [PATCH v2 1/3] drm/msm/a3xx: report CP protected mode faults
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261127-a3xx-fix-me-v2-0-839408d293ed@oss.qualcomm.com>
 <20261127-a3xx-fix-me-v2-1-839408d293ed@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-a3xx-fix-me-v2-1-839408d293ed@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXxd4FSJdrk3Yp
 AjCgs/vkN/XYQbFZLrPhsuqil2/fvxo2aFiYWDjLhJrWe04BedcLORIisim0HNJLGYfbpKudowH
 4iovpXP2NwUUlzNLqiamRtAVk0eYYd4e+qpJnHgcZIb7CjW+rIIyEWY3sQiW7+qE9XK/uQbhS7Y
 9cf1/AU/45rciv8oIKV/M//9B0qMd66f08bTmeMSmkIjJHjYP/4sQvx5DU3N8I7FazvsaZIGzwW
 CXXB8aHoiQgPaj0LJ4D4r6/7zwCWG0vRK5ZXb6lK+R6d3jVUJH5TN7d0DLJ43M4FxdMXwRkQyx6
 zX9/KAcNsOVrmMClONhJbTGYECWVr697oWWA1mEwrrStukSxsuk63rbUC8V5yG1gyRwCWEe/nnp
 CG+29fHhpgC/Gta9XdyrWgV28nM2kBq68O35+Ka9B8UCUQajIJA3irKqRgTn9HQu32l3HqJqeww
 nGNd6fk9ygCsKZbEwdw==
X-Authority-Analysis: v=2.4 cv=Crcq4X4D c=1 sm=1 tr=0 ts=6b2669d4 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=u5LhaJVx1o9W8WnieZoA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: Ofpj_7I_Wrh1_2VfuxecWJGW3zG7MfY2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX6qr389qp/14N
 HQiWe8HEdiT/KC6AN0J2EvOpgjpjnW/4xW15UCNe5StBj/zsvwdoHuyrlZTibtVBJ4YbwrEywFe
 MpP/eUyYmktdQ4v61S6WTQU9jmP+uio=
X-Proofpoint-ORIG-GUID: Ofpj_7I_Wrh1_2VfuxecWJGW3zG7MfY2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 11/27/26 9:15 PM, Dmitry Baryshkov wrote:
> a3xx_irq() acks every interrupt without looking at it, so a write to a
> protected register shows up only as a hangcheck timeout with no hint of
> which register was hit. Print the faulting address the way a4xx and a5xx
> already do.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
