Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805593;
	b=PoYo/wnd/VaE/DmS/sjT8UMFjXc4WqnXgpgv69yT08zO0P/J3tL5dfaxQSvBswj2WZKA
	 s5ACyaiBV/1CP5z0/hdi1ST19aiBRiPoUo5xl5EXssAkrgD2+izpmKwXgQgXUMuaz+pyM
	 i6UH75h2eIuw0KblvMUcAyZv2yEu12u1yMFNBpI/EciLCS8nUFQhYqFj+iJls6+ecAHtL
	 +3lpk+n4cj7s/ljYgzpM6vmkB8MKnnI6A9xFX8xPkibgNtiG5zwP0sYGMGdk5iK1pf82r
	 9V2tt92YBl+wKNWa7QLulEz0u2LQrNVTqrFSVGalMtvOoaW1Sq6iXIPoYJ/nhLIZscw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805593;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GS3+Ks4RjjZyII0N3XCV/NvkhQFFvPSqGYUvASZDsSE=;
	b=yjI8BBWwwtnDz9BZSQdky4n4hO/r1He1HbPwYHwcQpOtAA3gIIU3HWmXQKL6/Qy9vu3W
	 /FMo0EYOFocAbXnCzayWXs2za5HKzX2Ri2uJrWhJh38HyJNOnqA1xIsEiLBdAnlFrBDse
	 wRsyhl9KEwEE8cIOeAY6YT4r1Fmm8VwwEyN483BYxo+nYyjtx747Mq1nvC11r4NQVFPEg
	 tUTSwYdrYgOJZfv/ovCQ0LkaW003qZKAyRrw3O21TwgE+RcG5a0S7nlB3YAiHocSWaFo/
	 Yil57IF74wyVKXIFOZz1CzaLnuCe8S00YboTt8qjzi3p00jYaQ8OGrYCcxAQeC/ogeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agvqoT9S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dwENE7tF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E25BA606A32D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 08:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E25BA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=agvqoT9S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dwENE7tF
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97arTX2697848
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 08:39:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GS3+Ks4RjjZyII0N3XCV/NvkhQFFvPSqGYUvASZDsSE=; b=agvqoT9SK7b5Rmiv
	S/POsBLvOSxOYYJNnixEZMtJJTMijLnwz1zOQ9z6bU3FJ58ciY2PI5mFkGyqR6h2
	O7KnT01gdfbXy4lAsMvopuT5BaUFwhFDRnmsCJzRSky001Zna/q4nmQU4rjm+zyl
	j3fLH4Ud2EbeADz1fUx+d0m1DGjdlq/LxouvshiFFRun8QwhjAyQAMm7PD+Jsa6J
	l9m+FguIBe2hPwWnE6Dbt+BKx78h0n1+UtLHNFJwjBKU52y7bU7zw+o1WYdY6kB2
	NMpkV1MMcDl4J22U1lsh/asNi3V65VTmM2HdOyW3XJDh/AwwAEMHsnpdQ7FOZtjy
	jUbwJA==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173rk10-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:39:51 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921df409d6cso1368186d6.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 00:39:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796805591; x=1797410391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GS3+Ks4RjjZyII0N3XCV/NvkhQFFvPSqGYUvASZDsSE=;
        b=dwENE7tFM6p/et8BzwHfo/M/2RbMOIiPOPNY+9uMIbu6D5dcwT+TbTglDxl8ijtYEi
         X3FSXaB4bwp+yWYKVVOGs5NPUs9IqEs7coK5hCq2h4dbKAWSz3j2kpmEgAHRjD8LyRpm
         nxOF73Ap9PT2m0kpEGozxUhY0boT4+JRnr0h9MbKLvBD3sXhVTDR3Ln9zNVjk2NnVvpX
         qVqbljucAsBCLHdrLhDbyOetBCYY5NH/SI6aCZFLzRjlp2LSYDs11AYFndgAsdOWbiI0
         3e+nAZUsmDNDY/YllCDsgTCRluwG3jjihnxg7v+b+OyAr2950WCBT9mKRazB2hUBi8+X
         KS2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805591; x=1797410391;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GS3+Ks4RjjZyII0N3XCV/NvkhQFFvPSqGYUvASZDsSE=;
        b=xkNISWc5hOUQdINIbTr0CUHUOoDD38SoqlCVButLFLMno2re1C0y0Vq/vUB9lisNSu
         jglhDnJ1xoCap/35Epw1X2jnU+Nfk5yvPqm56jvKVFA3A/vT8N0uiOgqCfxHcGo/dQar
         NfPKX8Ex6DsPuSUaBN1Ln88aO25Si2GluE5tnESpKxAwInIB566VUlaBlfEBGlcP2bBu
         QHij3Ezrzk8xZJSTXmSOg2SEFAcbjuwheKjRGt5ROqqYiCVgMtd9RPeI7bWme/cy8tb9
         Ebh46UDud6aYjibPUeF5kpO+JGBGooZA7I7Io5NcCPhvn5t6KiDnSVeaYmtDKVRDa/Wv
         8exQ==
X-Forwarded-Encrypted: i=1; AL+hErEMnVY9vlw6Fmv8/Fk82d/RbS35op72wSPKN+ZoFJfuqOYag+v7uV3Qsz+c+DtBPmAZWHsHY1ZhyqEeAYk7@vger.kernel.org
X-Gm-Message-State: AB4q+uFr/tTD51fKMiKoNRpJ/v/EfJ346AeHLBgw+848vWxZnI9FKGOn
	WGckSQFHvEe+gUI9jv5LZq3n3taj3lFEtNYJOX/zuaxcnLzW4cAF1HrHEQLw4VeluNRNVxZsdNl
	roOeAIGzRiBKE2pGt8U6ohjQP7o01nqjeh9Oa2HoN/e3vsZXFTRARWh0/DNfih7wTRRy5
X-Gm-Gg: AZFdTZcOxncTQMHbIV/1Y2MSPkBeb+pJdjuTE4xCkKRYwMQEFLpiBBzckGKqoJEEWq+
	aPz9kIrhf5i0UDS3Ax0c38UPJ3ikWdATxxd0QaZYvnu95en23MVvECgHvgxs6Qpa0Z3uHGx3IoM
	TMvaCJULrEeO+3iQgBMI0Qr2gx0wb7RJjghGIf0bgfsWq+hJoDtzbH/dv0WQsgec4MQYeSPnyQ1
	6p267ukICBo3CjuUb6P/NVGzQtBaXLv2rmooviAhQzNajpIvoaOU+WHfzyaxeWTuVhVslVSY8Qs
	veNCIoZEsvn4yxF1PO0snh4/uXjsmRx6dU9CaaV5yPfDAAHsc490lPlqnuv90l0KdcbnXTYRjbU
	wDk969F4RkKlsAyNvIJmKsNY3o+oS1nRbPD5amQS4LChoILCuml3muSYi0YD3tKNKON6nAw==
X-Received: by 2002:a05:6214:21a5:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-923ca204148mr9635426d6.2.1796805590881;
        Wed, 09 Dec 2026 00:39:50 -0800 (PST)
X-Received: by 2002:a05:6214:21a5:b0:921:2dd3:19c5 with SMTP id 6a1803df08f44-923ca204148mr9635206d6.2.1796805590419;
        Wed, 09 Dec 2026 00:39:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6caf4125sm516222a12.20.2026.12.09.00.39.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:39:49 -0800 (PST)
Message-ID: <ceff968d-1c0e-4b4e-a4be-7082c579002b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:39:47 +0100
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
Subject: Re: [PATCH] remoteproc: qcom_q6v5_mss: Don't disable a regulator that
 failed to enable
To: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        andersson@kernel.org, mathieu.poirier@linaro.org,
        dmitry.baryshkov@oss.qualcomm.com
Cc: quic_akdwived@quicinc.com, sibi.sankar@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261207165524.1918590-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207165524.1918590-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 2Qc7CBSTcooGhnoPtwGA1vlq_V_us-Lc
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b1913d7 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=FH-C201RDjXGVWYtS4wA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfXxp0zTsgvaaLn
 S91Vad0ZhfggRNgPs5Vw4Swc9zOlx/fVEBgG1kDN17kZDqeIKIfHZwduL6MQMnz1jAcOKDPMEg6
 luvZMqS5gmI212bZwoYcq4IxyeQaSYY=
X-Proofpoint-ORIG-GUID: 2Qc7CBSTcooGhnoPtwGA1vlq_V_us-Lc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMCBTYWx0ZWRfX51KyzmtwbgCz
 yjlV+dRrFkwmfcMpnXTym28hKInLooO1MeEwX+eSzI5jbQGuDbnTVJp5VpSO3RdR8CNj5Kf1wqW
 hgusKAY29XcK3n3BlQfc8cLuYekPAUpv0jvfyVVPqXL022LUmhgIqPHyj5Q3cmOdUW7q953Qo9a
 I91grRPBqMK4LsmHx84bT0bsB1ye5n7MqdxaKph5NmDEP1NdvhatFPtSkQF28gE58KatVCjjfN0
 /ReR+WpVtlamtt2n6gaRmbPYRW2lr3stN0+J59fTmG1TV8e4un0PzLM6+QrIGYNl60XclKv7F+x
 K0uhFKvbnKRZJdKSfxVIdGAeN5JNGhcUmooVMHIFUVkn1kt5PALD8BO58SzXd34dpl1GZV9NeAt
 xNL5NRKEJdGkVLiPP4fqkOFHPdZxTWxT6bIdIBexpsBgAWO+UaABw+JnbvDyeIuWSGx7rhw5sBm
 jwN5sWjPe1rU5Vgo02A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090030

On 12/7/26 5:55 PM, Gopikrishna Garmidi wrote:
> When q6v5_regulator_enable() fails at index i, the error path starts its
> unwind at i and calls regulator_disable() on regs[i], which was never
> enabled (the failure happened in set_voltage, set_load or enable
> itself). This triggers an unbalanced disable warning and can drop a
> reference that another consumer of the supply holds.
> 
> Start the unwind at the previous entry so only regulators that were
> actually enabled are disabled.
> 
> Fixes: 19f902b53b47 ("remoteproc: qcom: Initialize and enable proxy and active regulators.")
> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
> ---
>  drivers/remoteproc/qcom_q6v5_mss.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/remoteproc/qcom_q6v5_mss.c b/drivers/remoteproc/qcom_q6v5_mss.c
> index f6cd6cb688c6..0bb9c26c0460 100644
> --- a/drivers/remoteproc/qcom_q6v5_mss.c
> +++ b/drivers/remoteproc/qcom_q6v5_mss.c
> @@ -336,7 +336,8 @@ static int q6v5_regulator_enable(struct q6v5 *qproc,
>  
>  	return 0;
>  err:
> -	for (; i >= 0; i--) {
> +	/* regs[i] was not enabled, only unwind the ones before it */

This is pretty standard practice, so the comment is a little excessive

A nice follow-up would be to convert all this to regulator_bulk

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
