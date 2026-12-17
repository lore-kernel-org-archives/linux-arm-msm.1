Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500726;
	b=h+EBsy8R8lG8I8qn+JTqcxIu5VxYlvilnNcpNvmTP2xkK7k904wYdZ1M9f13WkrGeuoY
	 6t2ciVwPD4MK8RPGI0IY/s3D7Rz9HybyJtmiefEi5VLjRQD3A27cXLlRK5uIFpMeL9yqW
	 GzCIvpe6jRtzT++N50sJkwl7Q4G6wB6+/eQj0pnC1l4zOpphWnAIUnaiF2GGZxci95aQ4
	 1Bewuv/jwJcO5UwPHZrFSKc3+rUF+RwWhYH8eAxHQxM0A8/DnXb/WmoHzX4ND9c5YHsM/
	 3eBL4bcBoByUMU2NEsHMi1igo0svgkynFtEpDLhA7dnI3porgPkMEYUXSCY+oyDQKBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jW9Ez9H5dludMyIA6b92aKY5ul+sUZPNpKmnEscSrvE=;
	b=o3x+SF9aCvG/V/D5mQ2Kn/bxR8ccBuvA4rQ13lXREkf5rjVYrk4myTJrvOfak47qjuVQ
	 dXcP3B184GzzGlrsMNcCvsixJm+SlLb/9rAfoYS/ua8e2LvJxCCOB+1PEKm8FQtidCCRO
	 vzVGuGQjp72OcZLHbvf1z49LGFdTxY3Ls85rLrKqgEvRoiIjjSh2IbCtD/YL2wZg9VP83
	 7H/72DQ2GlNR2j8qly9I609/31DPom3AhGC5vyLUwHrQZ6hKD+/nZr73c9+dCm5RKO24P
	 7Ng05Mw31rXctmjpb9byvFeOM0oB03PU9Hg8bTA7d11IbyCCOssvsnvyjn/zh15vUuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2Oi6rQs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iihiTntC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F69606A336
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F69606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2Oi6rQs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iihiTntC
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iS7N3859878
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:45:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jW9Ez9H5dludMyIA6b92aKY5ul+sUZPNpKmnEscSrvE=; b=b2Oi6rQsn1BqHqCB
	4yU4n640hHujuUdzljNspfZUvS6DYv65Nf3IrgSZ0os0NptSP72ObAd/IewTlLFJ
	QVMGBEsO8DyusThDPPmFaT5AnBTgznZLHPtHC9XWhpYYKT/Hem8F8Alhnia3H1TX
	pjIUr0/Hpl2bzKBxJkmIJQbTjqZC7VPGlgY/cLKCcwC0MEdiGcV8wJqHasOXkVJp
	ibapiqh9bDnV7sW9WKUgyFlXZ3qAllN9HAG232eo/DmEQsxhG02xfB0ddUdrYGeN
	dWHUwq/auKbXp4hHcpt0lZxFWSpwA02votLnqAK6NLWVC9g6ZdsQ/EsXxTXBS3c9
	AWwPOg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce805a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:45:23 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-536540909e5so1501961cf.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:45:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500723; x=1798105523; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jW9Ez9H5dludMyIA6b92aKY5ul+sUZPNpKmnEscSrvE=;
        b=iihiTntCh7G3snVU9k+FV6g5EGQ7YJSRDUGJOSjxQSUV2pfv8OibxQuTz6op6hJ1sb
         3FD8+WMW+jYiMkliHCW9Sgt82cBbSo5C5TnDrTxfogMMjoxFkYxNs60MdUEGQP3ChM3y
         ZiTEkWdRctzr7uyTCiXdaQHG0orBLV3rsiWMFlPIj0TuoZe2pWuL+U4XPgengmSZahuY
         p4/iIqaBLSmiM6lMpx6samhp/867jKiiNHxVDqLuhUWnJzS5iCW0fJ1jP5I0bRNE/ZiF
         716p4u7B0iaWmAHPdoXn3mqegB2iSaZz3pFP1Y4V6BK8taiT+tvBoJ4A3x08IC+NcOF0
         FfHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500723; x=1798105523;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jW9Ez9H5dludMyIA6b92aKY5ul+sUZPNpKmnEscSrvE=;
        b=2Id9csa5KIIYG/V2sDcVWzepUpAWBItX+Wkjlq7UhIoY9us4d6naZpEV+iX5LHPrr4
         hwExdWo8wpoG5Zse0k1K5OZkR5o824eSU7z/Z016mY7RkJPks6hJ53YUt6KRHgYgia0v
         5A/8ASCvCZmG/GttIx7EIrIg+TsQzlOxDEw2N8fQu5O4QBSeYiHpTO6uRh+udB5/GHQe
         F1aYyiGdSepXRzl2UNa/ey6O55nccQxj87SDMxx6p+e7cJInDcu/rVqlXiRRt4qHE/Rm
         D5yVnDF8WSB/5y6vwUA3W7q/trFbMuq6iKdmzKW3b21e5BK4ST53OSSjHin1C+xVJNMc
         B9HQ==
X-Gm-Message-State: AB4q+uE53xUIzm/MHOD6pACuV1mrABf5ezC68kb9FbHuI41mn8dgXJaO
	FFY6KPNFcA9QFXEcncR+mBobndBKu4vZBtw2/I3q8WcyrATVUqrJyW+F+piG8EbpP3eP1x2ey1Y
	+aJLBNiizp0wD8uUlNc4j/gB3EKBabz0gPAlN5UaCI/NkkQPVDLyeXwug3b4eq++3aoeA
X-Gm-Gg: AZFdTZdUpeTYRMi5g6bpZlEvcUQZYSbSyOAZS4tX5LrXCnXj7GKrTxingAgNf3wugsO
	8YgkjTAXocd2jXDVhk30MK4Za853Tlqz+rdU5Ieei/a1pB4wbbSMX4a44t28iB45zawEzdoQlYT
	Q0JbBWP7iXqAFixWTqFHy6SP//Iqkbf8VUsIP4zz/PhY1CArtCFrohJb461wTgNYYeLUOGpSW5z
	XGO+hrN3WpqvPru/SFZsSJDNtbPa4vCeTiAJ9BpKsKnvDdoJ7ulsgIZ/OjPeN49ylQ14J+DyF1z
	XFsy1Hr3Q8q9eDeaSa1WqQ6fhSHllKQvLxeUxc57LVLAbOqkWjUbdAELjHnnCi75klDnZXUmfQN
	9N6AcXC+Xhoc9gDz77PDFKSWzT3QW5/qJJX7SOHCrz25sczvL9FHdhLleeteLpJz07XZZDFZKBb
	kj1O0ThA==
X-Received: by 2002:a05:622a:17ce:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-56050793154mr21601311cf.0.1797500722964;
        Thu, 17 Dec 2026 01:45:22 -0800 (PST)
X-Received: by 2002:a05:622a:17ce:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-56050793154mr21601021cf.0.1797500722443;
        Thu, 17 Dec 2026 01:45:22 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e9083esm162273566b.18.2026.12.17.01.45.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:45:21 -0800 (PST)
Message-ID: <15665ab5-f980-4fdf-8054-db89cb6b7e8b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:45:19 +0100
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
Subject: Re: [PATCH v3 3/6] arm64: dts: qcom: glymur: Add camera MCLK pinctrl
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261208-glymur_camss_dts-v3-0-29cfeb218683@oss.qualcomm.com>
 <20261208-glymur_camss_dts-v3-3-29cfeb218683@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-glymur_camss_dts-v3-3-29cfeb218683@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23af33 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=E8diq5zZyDmVptx5oioA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 77Ddikg8lfjWqXKTZkSpT0TidVA9ilnR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfXz4D1BeQ1GXVC
 OqS51Dt93BNvRxqzu32bWNnnFa7MzRNqapdFLrQ8V81lIys/ulcYq492MLwuf2AHSahVXl+dpZs
 ZtW5Aqw0uyq8b+OVEFJ/3ppoQNLaznM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfXxw+oyqZHlDz6
 VyHG4AJ+GJjW9J9aeyBt5ED/Jp14MJWr5P498B84gObmkFzN5+VnnGj3g8X3/dIkGRbuxwxNoO7
 U9sEVkR2lqY3CInQVqbzrxpwdl1aJv+mPdcHu2EUHCLXMNv5DK+yHDsGOP8XGJbCgr8oPTuV9Nt
 XaPuXbBNWXgYw93v1QKk8+wmtVQTA4pjvTlAFzN6D63N6wLMj+Pk2IrKpFPDgLGt/Bt58KHpP/O
 ThhTmt0YFVLMfEzI3suualDy4xJTWKgYHWWR2HvKNxuXWEnZXSdDXkmyQxJtnxh/FQL9RQhh06Z
 FujARQxO7R8t9Lp0yV4Kxl3NMtj7SEK3q7cKOdsoVO+BSEcljvQR0IzmiHs9WFSZRr/wU/OksXL
 h5/j0PVVLzEdlwx/6PGK+ne6oNhI1/MpKJTOfX1EMiXdzhQeauhL+2q1OyRZDSDtGSgFHppZvcj
 9nQ0nwS38L6dIjQyW5Q==
X-Proofpoint-GUID: 77Ddikg8lfjWqXKTZkSpT0TidVA9ilnR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170038

On 12/8/26 10:03 AM, Nihal Kumar Gupta wrote:
> Add pinctrl definitions for camera master clock pins on Glymur.
> 
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
