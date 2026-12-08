Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720225;
	b=lNcBnFLDynVWQY15K9aQz3PlRNjhMzf1BS7rdm2BOBXqrwpw5+JKS64DhYHVhJa8MvPm
	 T+50fxFEuDUB4hKgnCemz20KYqM/SjK1Q4Vd2DRSJP6s6JbnisXWpXTD3YEn+gSNz0Nca
	 k5AbbF90RCvmWrTnSIMuFaq7aH9TQtDZ9wrmLr0Ss0l9k0JJn7+/R+zFCqx7YhMUnszTY
	 KEj865/F2cnhYvJoYCGPp8GdAposzJg4t2dBRLCKHqVoHISjak2OSTh5yS3NUvjTR69Kv
	 iSC9cOGI5YFGkdYc9l/NSEn6vdYJ9G+ceKxFvnoWEcWlw7gsY9r6ZQvq0ASxIcowYpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720225;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F/Y8Yb+m90hnFtu34Gr9YCP+jaSQZd7N5BWI9iLBJWM=;
	b=XICYRdwPtucSv8+6wrMc1+UPtEUcneWyU9orWVQFOjmSiaPTgNkdV4M/TQfidxaQztS/
	 tc/l7qQLonDlUmzXPYVlX9YaHiC0qB9XXtoNXAFt+C1S6KYJyPGqfAczJU1SKBnd0yTOb
	 ltqU3p0SAZacVNbrM0b8HiMldBFm+AR4pyEc02Ffvm8n4Wo21lC+kkKuRgGxctC+SebpO
	 02iBVsS1wFB+uCDpCN/mUJeTOsFCp5vr1TwtPFwsCSBqIOF9C0PXAUH8xSZUmguHEXEjx
	 XcM29kV6yl37lIJEUYoDPCCe2r/5HTkT6wrtt228l0O8q+80r64OI+VD5Dr5htXEeXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PzyLVBXW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZ6ovG7K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B9B606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 08:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74B9B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PzyLVBXW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IZ6ovG7K
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886rVe1745612
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 08:57:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F/Y8Yb+m90hnFtu34Gr9YCP+jaSQZd7N5BWI9iLBJWM=; b=PzyLVBXWiCGs3rDa
	SLgPEqvfmenYCCuphAf1GIW/zunGg52Xw8dt+6c2rfwHcc81uBTifKxs6zUXJjqt
	FIB0B6f8lYvWDoqXQnnt2jR6mk24W0jgeEmtBErnnlXoC81QAVjVJoY9dVCt7/RU
	8722bdPLXp7RJXFvSVhPNNIP2n/ahlVIZxr9d9UCD6wn+H3EkMSrJssjR3zFTp35
	8PhHSfpIxsIcBk7poWeA5I4kZZ57HLv19bL/NGx5OTijOA9H297Uwa08ssRBc7rJ
	TIBgt8tJ+crJEp7gxI37haP9LCs5N7gCMKj3Rp6ozx19AaTP1jdp8PdRK6RvTOm4
	NmUpuA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3er64b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 08:57:03 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0717e54b0so45101945ad.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 00:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796720222; x=1797325022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F/Y8Yb+m90hnFtu34Gr9YCP+jaSQZd7N5BWI9iLBJWM=;
        b=IZ6ovG7KyXzTT/AiWLI0cBLM9zmQzRoXEac+DGkSnz6IFDy0Bd+oTmoxSwwsWXK2C9
         VUrVmEHS+6gftGrVQ3cuITCEoCt1KQGLmIcGQyjCkfTOmRSULtk9W9zW/vVzTISe8E8i
         Tnkdcv7FfT76IjGzk8YcJXCihBilCBr9yFCDdmkbpK995bmp9vbdGO4J5M0iZDZ67iLK
         v8RK9vfBfRgfcm5mAV05fElC6MzdAHFPh4YgtPCTpIcDgabP4MFUGgA8Y78FrOdcb/q4
         8S6byc+9FFugB4slfhX7ELIzZOCtnONPcY48OJwVkBi/sVeE8I0k6P7bCxLXB/L4nMej
         0dDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720222; x=1797325022;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F/Y8Yb+m90hnFtu34Gr9YCP+jaSQZd7N5BWI9iLBJWM=;
        b=xYPHyvaCH+SE+Ax1s3F+9+XJORTpQTM0O6AZsKxYba+uyo9NatC60AhhVpAnBoJuai
         4S2y8NpVUykMabm1GPk2QfMPsai5o5lVNPyBRwCXK04DCOMZsreohdLN8H4EjH8vWV+E
         sySjAad5qH00vBhx76Hv5ilbrBxpcoTqbWoo/z3u2Q2siOtJ6tj9nyDvWwHorBXj9uaD
         GavC5iGSOTeHw98OU4YBf/14tyBDcmhe8IrZhAu8EPzpbvbtWJtorexFM0dYzvF4Pce+
         hlCwGLQksYMtya2YsAdzg62xSQtlo632/l0K8Yl/M2hrX69iyotfNQjF4A7wd+YVx633
         dn0A==
X-Forwarded-Encrypted: i=1; AL+hErGFH5YX7fLs7jyH68CaIdufSYi+Mpl4LMSNjrbt+utEY4jWoQT4THnb5vkdOvcha092y/FmuVVMN56weDPL@vger.kernel.org
X-Gm-Message-State: AB4q+uGP6zDv/oxZa6FwIz+zbQEk9JSOPG7w3pTqk6O8UIyGMS9SheKJ
	+TYHrOYmBIip7JIE1maJ4FfgmwBa3pvBaI14RM6HXm4NzjpZtTq3oZYzjwgEK6D1kzVOF7lgxd1
	0Dtr+xSpOyBwdr+gpdsRmqyTcsWZ8Ssdqik+s/NEtNzQ026JmIMnnc59ESpMJx0ogEFBO
X-Gm-Gg: AZFdTZcuiE5nlvhJ+Xijstdj7343HySeGX7HGxVa6BDINzqkqMC6UQMqIiYq88Eyyl+
	OkQ1LOOApc5J5b4Zy4UGZJm/xhrIkJoi5DFrSl2HKk3/QugM9f1C/lY0JtTW7VJeR8SlXOuV2/X
	k6CEfuBdKfaC+CIo4O4ASDXMZ+ABoWrePR7GD4SwbpHU7EmI9WTApqSAyVipx2DemIsu46V4g+Z
	hHpGI3g2hg3NBXtnthS0QQsFjstpan/u7NEIS0PQW5oMZprCX/epayYw+Nlt9X+7R/l5spPS3/r
	ewj5DMYgTqrPpLxbuIN9fXnKIev++BHCRgXxCwnJuyKojnI6CKIuE1Se1vans2CjiuPeb/yoEbI
	9HOMWJynAW62oDxz0NyJXGdHsVDIf6F8WULhWOJd6cL3bOkvcBTk4uPPLHZeyZGQe26i/2hFyIe
	0G
X-Received: by 2002:a17:902:ea01:b0:2e4:b37a:d577 with SMTP id d9443c01a7336-2f1ba1e4332mr130788655ad.43.1796720222245;
        Tue, 08 Dec 2026 00:57:02 -0800 (PST)
X-Received: by 2002:a17:902:ea01:b0:2e4:b37a:d577 with SMTP id d9443c01a7336-2f1ba1e4332mr130788435ad.43.1796720221624;
        Tue, 08 Dec 2026 00:57:01 -0800 (PST)
Received: from [10.218.7.34] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c609sm64007695ad.34.2026.12.08.00.56.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 00:57:01 -0800 (PST)
Message-ID: <2f8d8810-5bbd-4f88-8619-340877a10f41@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 14:26:58 +0530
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
Subject: Re: [PATCH v3 2/3] iio: adc: qcom-spmi-adc5-gen3: Reject empty reg
 property in probe
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        =?UTF-8?Q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
        Andy Shevchenko <andriy.shevchenko@intel.com>,
        David Lechner <dlechner@baylibre.com>,
        Jonathan Cameron <jic23@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-iio@vger.kernel.org
References: <cover.1796242847.git.lee@kernel.org>
 <d9bad47b19f3a0401f3a9c460b385321b711686a.1796242847.git.lee@kernel.org>
Content-Language: en-US
From: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
In-Reply-To: <d9bad47b19f3a0401f3a9c460b385321b711686a.1796242847.git.lee@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: rgReqY0Ak1FebgiyBAJVy08mJplQUhBU
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17c65f cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Pw5YA6NbrWedUUOgHvEA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfXyAlMTSUx+KD1
 kWoMQmAQFBh9xJ/mdkX6ZwBp65bEu5f0XjKFvRsUXjitf2UItMZuFbTkntUQBxzOmL9GET62Blr
 FoI/kTYDpERWMWnbezeqbYVZs4rxfYw=
X-Proofpoint-ORIG-GUID: rgReqY0Ak1FebgiyBAJVy08mJplQUhBU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX+IIBPmRt91bL
 Tk3PkL93/E6A3qqKKuzL2bBA6RIS6ov2wjNfz0ChXbSYtzSMfa5sgOsyJ+oc2+OYRapmVQz0Fq7
 0gaolpiMIkekVLqMmgbdufEsT++zbsRV9xlxgN6KaxuWSzwrYFbTZ7L2DYTflrmcEZhvk4RhGX/
 blJv3zMMGVi9aD7kix2MRtWrJsYhT+XqpbAeL1+1mMDbY3qB1/1mKnmkUiCLHWzoV6k4ufAoNno
 xSCsGQD9q6mtzTKzeS8xpzdK+snwPfFldDZxzpDwzE3O+VLLI0CdGZdkUg7PBHjnwKOIzF1+ElF
 qxDCpVNt30uVkqKA915k12JlGoJc+IHJ+SrjLdJ3SprbK+hotRVd5EsmT9CRUSaHazLwjJz9Zt1
 nW+gdLmpsXH5v90uTiwZvCWIyuX7Frc4SR9tyjn7yla7TETUOQXFybR/k5mTH8BtmBJACTViKRY
 GRvgJhRFy6nHHSs7A8w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On 12/3/2026 1:51 AM, Lee Jones wrote:
> If a firmware node supplies an empty reg property,
> device_property_count_u32() returns 0, which passes the negative error
> check in adc5_gen3_probe() and leaves num_sdams set to 0.  Subsequent
> zero-length allocations return ZERO_SIZE_PTR, which is then dereferenced
> when requesting the VADC SDAM interrupt, and num_sdams * 8 - 1 wraps in
> unsigned comparisons when counting TM channels.
> 
> Return -ENOENT when device_property_count_u32() reports zero elements.
> 

Reviewed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

> Fixes: baff45179e90 ("iio: adc: Add support for QCOM PMIC5 Gen3 ADC")
> Closes: https://sashiko.dev/#/bug/linux-d8ad5868-82f5-4c97-bc67-84ceebb10a1a
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
> 
>  

