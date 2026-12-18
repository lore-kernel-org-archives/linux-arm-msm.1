Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593549;
	b=jUz59hLSBgnYFpTiMAofFC2G/MddsqaEYfke92O7BYJyWfvv9xNr2ezToSDMd0cIiqUL
	 hCwNxbG+4N+r9fIWjDHCunsK0qc2cl0dVIweZrP6D+CXZ9P4/ZGknq1B8l3Jowle2UPqt
	 RwiuNY6mC0YQj+xCgFWZT6C7lrcwYdZkIZWAA9+iMu/51Z2hGmB9sy/WNF5DlkYBSWu8q
	 QhmOvcnfVxhAU+Fpd0RazMFEuyfoenHNOmn1H4VztNS6qfqDU9qQg/mmcvRSDwtwQ0OL3
	 VuWCPP+vKPrlFFFNjbYRNbhZuEuymYLf12frivFjEiQJIkLZkYsMoE5cuJ+KckD1WIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593549;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rZwllBvab/FOZx3EpPOwzEz2Nl0DaywErPmWJDpt9FA=;
	b=0DPAjW612KT1gNCGTjxBPsl13u2xIYGIKLbbplqt/qC0TW0QC8Fugiml9pekCw4awxxR
	 8zKsiINbLmFC7e34gj7f6uxmrR9J3/U31PKxWHAR282LQRrCBEci8g6obQZQ0PL5I/6sw
	 fgMt/SUgUodhabmYWA/ujqkMLxnUvH5nfRRzxesx/44hCt6GK3A0upFRRA7utFZYmX5Ym
	 JusMnxX4C7drdNCO0+jH444/1cqLorBpxoq7AJJ7nK6ZxUrU+rBSnqe/W8923hMA5Ogyo
	 MJfYrf1agwu+48O+KeLquC+zTBMUAk+Iu8MpnJuQ1jVgJRkyNZOsKXbUjERyB/9n56Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RnocxHDx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bKtYcTxK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C90606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C90606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RnocxHDx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bKtYcTxK
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q9NN2015425
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:32:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rZwllBvab/FOZx3EpPOwzEz2Nl0DaywErPmWJDpt9FA=; b=RnocxHDxfJtXdEPZ
	eS0eORAQv4YOjclv4pyqB3ayqtkjbYUuDNR/eQyNdzRsbjSjLzkrLoOXGCIWMNQd
	5yKtmZrYJu6YVrrl3nLwPbxEORkvy5BMFQOVjJNbFTImrnaz4rkIFkWTIGYKv98o
	WDe7odlQUV7Ax6HR+itNJDXgHPsRIGoCrjPguROe5RRezh+SM7Zpb2I7xe5tzCRO
	tws8qoZL5m2GoT4fQfbR5AiCQj+HijoiR2d/7hQf7z732jUfwm7DVhGaEl4jthrB
	bQlpVWtmSVM7q0GaxDv70zVEoT2wtLqM7lwGI4cncCU5dJNFNTnytx0oCGoBa4jo
	ZpmSAA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abe2a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 11:32:27 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f1f1f2ecfso52755285a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 03:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797593547; x=1798198347; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rZwllBvab/FOZx3EpPOwzEz2Nl0DaywErPmWJDpt9FA=;
        b=bKtYcTxKq4KSJjDskQI2My/ih14SB+607n6atPBJUdBkH9lxSYY01GBFsywa33c76u
         v9GeGBoO5bd/2nUKPoACDXyQ0iwmmqb2AKtN1sOsHHK/h2wtDxUZ/ofzXRCWqS7mzytV
         P/0BG/UVDeeu4G0G1adh5h06e+3009GJJMBlYwjEEZs5Ky8dcepR5sZTnRuRBlqE9LBZ
         m6EKJKoFaY7C+47hcuwbn0c5gwQJ41dVmXZOKmzKunD32svIkHrK2eawhjHXjwY2/7f5
         WKWWey/c+N4jWrD5LgLElq1WAmqWz1SqGrmMqRIaTOvSmO9AFUT7Wjvabv3nZhUAYJdS
         C1PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797593547; x=1798198347;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rZwllBvab/FOZx3EpPOwzEz2Nl0DaywErPmWJDpt9FA=;
        b=WrqFqNBS1MXZOJo88He6VG05Yy3R9A4VYJs7xhVFMdbazK7xIY0YrtntEVVdyjNB6r
         9JdOSX1XoG0mPV3BOPoEdgk31thWjIiHcbpO4sgOl3M9HJNKoxPDJJt+d5oX4U/o4257
         P78QAQCLS4YI+YLAhXiTkWQ7Cx5WnIbgQeQ5t/tS8cc7xlG6/82P7LEyG9Eamlwn+p1p
         4SfW73ZSIO4v/DM4/V41jU8JcnHORFMgcXubyDEcINd5t/GkFYiuWBYRuhoRLWQ6mfbV
         1+bJvG1iJQWWPWsI0gCDSan1vWTk9/80LRJ72SBMOR2S9/RN8zk3pLkBUhhZGnKmCZWB
         t4Mw==
X-Forwarded-Encrypted: i=1; AL+hErE7cedDjjSb/LTPzjM7oOd4UHdCGZbWr/IZG9PAZSzY6lRxGZZWVfAMfWQxs0fEXAw9kmjyzE16w7YFPbRC@vger.kernel.org
X-Gm-Message-State: AB4q+uHrtYSBAYY7zB/TBR/4219lkSD4QBy6Woli+ZN2lR1bZpC9HblS
	LszjITj7Eqbsuk2dEJsxBdNGP92yi0EHbG85myvMiIcFhDN7a2mddx6M12y6mpKck3+fVIl7vp+
	GXpoi82wdzuvyipZN/1RMDo3bry/IITPnWLFEsv5f6dXn9n96iLfbYX2oLikwIsa0gR3N
X-Gm-Gg: AZFdTZeTE+IaKJPE4iB694BfK3RtlQbOkoap69JAsB80O77u8k7uCcdChtVa7qFeteV
	KNwfCtQW9H2SKx6C51ifslo96ETlL8zaq4SXQ8MMgXO0HPcCbVn8YKah95KhUbnDHt6QwUJWvDg
	iB/GiRUcQIL5E7eSFzIRKMMacWrUA7udOkmxG9XEQlTRWrv+zsSZ5k/RaMBgZntidpHNNeZF1SP
	enW7qvGSHs6dWcg6hFieyglKk5FGNvcFlUjTJHt2zkV7aw/XVnvTOrnfsMzSKY6I9CFlI+s6/y8
	e1CK7OaQwgjgTlCLgxL1i2xoLBpz8V9OAosXLxoFseOxKergHLEXEC4DTOkvsZPVSOAqmo9Kgd5
	UxSed9a1xT+AfCxsEbZBqxr1eX6Le8PhUyyftYtmW14lJ25waF+SbZveyWYJ9vCjcDmzoVimAoB
	aysuSRRg==
X-Received: by 2002:a05:620a:14b7:b0:950:bde6:a399 with SMTP id af79cd13be357-950bde6a64cmr140578585a.2.1797593547133;
        Fri, 18 Dec 2026 03:32:27 -0800 (PST)
X-Received: by 2002:a05:620a:14b7:b0:950:bde6:a399 with SMTP id af79cd13be357-950bde6a64cmr140574485a.2.1797593546657;
        Fri, 18 Dec 2026 03:32:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567bbf9dbbsm222180766b.3.2026.12.18.03.32.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:32:25 -0800 (PST)
Message-ID: <6d902d8b-5213-4710-9f78-8a600116cd20@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 12:32:23 +0100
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
Subject: Re: [PATCH 01/11] media: iris: let the VPU ops override firmware boot
 and interrupt handling
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Robert Ijtsma <robertijtsma@gmail.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261218-iris-sc7180-v1-0-2600d5dd35b2@oss.qualcomm.com>
 <20261218-iris-sc7180-v1-1-2600d5dd35b2@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-iris-sc7180-v1-1-2600d5dd35b2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b2519cb cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=JweEDGBKoEBFEl3ya7oA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfXwfvuZijKnnbe
 hSi7BMJfrcmi8PGBZU3Ed1IW+V/56a7ONunZzKZ5w13GNWeKH41SviUuRZV9SugTslu79mjTF+8
 gp7aAVup36QAq2dEIvVvXa+IFNnODjE=
X-Proofpoint-GUID: UjxngpcXcX6zgJ37Od9Do4FJsCwFq-FN
X-Proofpoint-ORIG-GUID: UjxngpcXcX6zgJ37Od9Do4FJsCwFq-FN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NSBTYWx0ZWRfX83zVId7yWWFq
 3Df7Eczhlm8tyYUHE/RhYISBaRDlVeUA3A3W1hX6ilc29O9UEbEydVIALC9vdbvpV1Acw+K/7/C
 k5z+uJjbRnjug0QwNFTNM+bKg3Q9nAAy1ZvFJVUAdnINiqLVuPpJ5FRVk0wvf9mj6ZV2LEuAPsK
 ArWTufZnuo+QK4Se+XhmLxnMZb/A5h26tG55bassRsAa7Q5f/DPjq0LZ+GFTbMwvGCYiMQxUFAU
 7mnYq8Cs7j2zvhMJ8IsY1q1rfwTF9r5zt4JAdKdqmM/MNe//HcmpqgmOcLeZeZ2iEcflTIPIdNC
 6N7nj8FfIS7S3gGFiM7hYqwlWpuzyYYkJuY2s2w5/RbRaGWRdENkwQAULrwW/4njRE7ldE3UhHr
 B76Zta0k7KKuzfesi6EUAlIIuCWMDq3kPgxxV6FnWG6asBkpUfGcgjruSclfD1QNRc71QlFpxXq
 6ZmpD3jasG4k8/pXPpw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180045

On 12/18/26 12:26 PM, Dmitry Baryshkov wrote:
> The firmware boot, the interrupt raise/clear and the power collapse check
> are open-coded with the register layout of the VPU2 and later cores. The
> AR50 and Iris 1 cores have the CPU_CS, CPU_IC and wrapper blocks at
> different offsets and need slightly different sequences, so they can not
> use these helpers.
> 
> Add optional vpu_ops callbacks for these steps, keeping the existing code
> as the default implementation.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_vpu_common.c | 21 +++++++++++++++++++++
>  drivers/media/platform/qcom/iris/iris_vpu_common.h |  4 ++++
>  2 files changed, 25 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_common.c b/drivers/media/platform/qcom/iris/iris_vpu_common.c
> index f277120e80ab..f151c6dc04ab 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_common.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_common.c
> @@ -73,8 +73,12 @@ static void iris_vpu_setup_ucregion_memory_map(struct iris_core *core)
>  
>  int iris_vpu_boot_firmware(struct iris_core *core)
>  {
> +	const struct vpu_ops *vpu_ops = core->iris_platform_data->vpu_ops;
>  	u32 ctrl_init = BIT(0), ctrl_status = 0, count = 0, max_tries = 1000;
>  
> +	if (vpu_ops->boot_firmware)
> +		return vpu_ops->boot_firmware(core);

Shouldn't the function pointer live a level higher, before
iris_vpu_boot_firwmare is called?

Konrad
