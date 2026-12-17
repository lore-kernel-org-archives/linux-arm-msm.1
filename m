Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797483527;
	b=4iuRnQQmAU1gtVy2qC15QT3kFdSj0B+EM4k1pg1wQtOzfgSrzQ8Qhhw88SpZg4du78pE
	 V6D5EOYYHxnG2h4dDR0cnuR59vaj2z8HfUjnGRPC+m/Zj4cPqUIFIhHMqXiDIqdUdeLqF
	 8n0Ue/PUl/LK0Hmhw9641X5QbBKn0ngVaDJIH+PO35p0uPYG3l3MXZyqw0+76BMnfPfos
	 Ku0QFJMpTYxW8hUmzF4snI2iXcPSyDvy1MMrUEmCGRZbj7WciEo95/AQtMO0K8mbrRuCZ
	 EZVmktYlFQBoULupXRb5WwqZtcXnOUu4CtjMtHiY3u0esjoil106ZPiTzh2NO3wvzNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797483527;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cvN+u3ApqDSXSC3TfC1gAmrrdoaLj4sRu0XdBqA7xdY=;
	b=oPd4zlab9fIWvMcVkC0/OhWqarVVGRxkENmc7AclGhKbNsWp4+9JJJUF3gsrsITW8f9N
	 V1CwdHRAlAkyioPHfbj8IYgGqo9CFLskIWoGpH2ReGGzZYSDSOX9WOy3vW/lRxh16/qOh
	 E++nhvJg42NTvfNTuNaVSDQt+RSDi22z4RNr0Mg7YVrqKcqIx5nE7Ajr8cMvs1X/H+73u
	 UTiGgKnD29Huej86iuIL/k0ygo1zoHh02nM17Vj9lCJUFd1OzGTFhOaGAcA+MaZbKaLNK
	 HlV06ZZl7uVJoy/6YiNaAhoSBEKsWkq7snq+PTFEPPt4Xl9pDxnsTsFHLgEEDPRr6FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vaz5BJ1Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ipaxGrqM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBAC606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 04:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEBAC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vaz5BJ1Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ipaxGrqM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b5jv1317959
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 04:58:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cvN+u3ApqDSXSC3TfC1gAmrrdoaLj4sRu0XdBqA7xdY=; b=Vaz5BJ1Y75AUlrM+
	o2wRTnGkYK9NZS577lEo35UEd3VgU9wQIfIfyCrFIhRiyfr9/iyCDlekQex2+Jyk
	SXIMDHZ3m82nKqfD901+mGfIlgjdCPa89OLRE52LTIDtsfHM1a1de2XQeAwnh+K2
	UbXyeYoMnViSb0Dn8hKSROXD3TprlKUaegdHvQfkWluzUKBr7LYSQSIAKj/IOefx
	P6g0ywGwhy8PGLEzOXhJKF6KAV+J0ysRE+abJcwBAsRK+tID+ePJMjzDvIjOEWV3
	jvcBdbFRQpVRJldZxgONCi5vbTRkbQqSAls/dIdbfw+aRpEK5JpQq+kEQibNOX7k
	vIWKCQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cgx4c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 04:58:45 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd65070d3feso235583a12.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 20:58:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797483525; x=1798088325; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvN+u3ApqDSXSC3TfC1gAmrrdoaLj4sRu0XdBqA7xdY=;
        b=ipaxGrqMG63+K3d01LglOeT1v69f3PFClTiLOhArEGyD4gJr+XG/FMYI8QR2kOVWvA
         c8wdSxKdANwgCB0H4GLN+sUx74pLP89vkdpgmlEyz7JyGumWAeDgTtMgmQfJkI0YUuTb
         og3Qd43l6FylzclTH4PiTmtcD2D8nVTz4l8M5U3mpu5fdme1rUGxyKJgLmiQ1gAynfmI
         ygAhDPSatcolp7H1CUE9JPDj+MnjanRuCg46gZTpuN1qa6ETjff9qn52Z2NQGd/h9N0V
         UqC7Ytlm+xw18fLJHgF22nUU/+DkvrueAqXPqDKBWdJTWQ+AMCbZLwmZZVn417wHv63W
         JXVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797483525; x=1798088325;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cvN+u3ApqDSXSC3TfC1gAmrrdoaLj4sRu0XdBqA7xdY=;
        b=ZyBXf9ADt78PHn9AderfRki5upaVgNRrPw/qi7T+PePfBnB48Fv4BkKHdXGr01Moup
         ijKEuY050rcih2LfK8Wvmut8aXdEljOX9VysL41lT5sokluqzR7NOlRIvoZmFv8LUsJ+
         oNnRwPtaKZkX+Dp3+53727kggD/802SHdIvRLKs5KrPQeGntxfJob8xVnJBnSKE+oPqU
         g36sbbp0VHrcBU3MfeymbcgnR1ZaZpmKdiAS4Q807UHfQYJsF8tGZjuzcZzVPmOxPQPm
         f1E9DOVIuLRh9KXsueuw2ciq7bTsRNwlUcooEilCSPxPLNvp4OvUIxjprInSevly8TB1
         fALA==
X-Forwarded-Encrypted: i=1; AL+hErE1LL9H094mZ49cExvS1y+3taDgQxoKBy2eL2iGIJ38a6jkje4M5vQaJDgDQDOdDWMWrh4xIj+N4/TWFI9C@vger.kernel.org
X-Gm-Message-State: AB4q+uEkHAxdTsuPLcD1W9u7h85GidPG5Z6JFNEmVaF5RJes2jOU0MFs
	YTqIJlJe/Ua+CP32pHMnV01mQnPp6mOz/uQVzvJfvXyGqvMJM6XQEekVN7qcVApNaYQrJKTH06s
	V5qDHn0m4kVXY7puhfLXj9f0idd9OFCn+Q4b/zdMsB2XnnuiLBeuza+U4dUYDOK5fwitu
X-Gm-Gg: AZFdTZennnNVyPtzp00mTXVKXyvQoliM4dTswNyVlSD8a0oEKMt8c6ElnfXuDUVIgnb
	Nszo4Yg8B6KMSW/3bJ//H2TJ4RDHEo/Io2yrhIub+3qTNgtcsuFWCa/9GpUDEerAmpgABPvHMtn
	pBl8cZl9XJuxjw/zeMOS7Xs0omRN27eSW8YsKGJAL55NHepUpRYPhRX60CxRqKTbJgJdSlGIEuG
	KiCoVy70n1lXUujAmJyosXWYpllcwEekyAVZxM5siLMFxqLOZNiIN++RD9Hp60DHiMOa28cf0B4
	ab9XaiGDFPDxdaGO2GcLXLqim5o13eU2QaSf54vrvY2d+AzwIh2OL7SyuVa0U3XTKSTQufkJLtD
	2iJW6TgopQGh9OD3npyq9HLS0AAjZ/wwVGU1gLxNIl68xOZsC5PPXqyqXnGViVTa6lXgU44UZOv
	n6YwH6v8zol0EfEOk3
X-Received: by 2002:a05:6a20:10f4:b0:423:986c:2aa3 with SMTP id adf61e73a8af0-429e5fd54a6mr672230637.4.1797483525327;
        Wed, 16 Dec 2026 20:58:45 -0800 (PST)
X-Received: by 2002:a05:6a20:10f4:b0:423:986c:2aa3 with SMTP id adf61e73a8af0-429e5fd54a6mr672209637.4.1797483524811;
        Wed, 16 Dec 2026 20:58:44 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d5786dsm3260156a12.6.2026.12.16.20.58.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:58:44 -0800 (PST)
Message-ID: <10e4cf6a-cd88-4b8a-8c19-63938535829c@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:28:40 +0530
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
Subject: Re: [PATCH] bus: mhi: host: pci_generic: free saved PCI state on
 error and removal
To: Xincheng Wang <26031212453@stu.xidian.edu.cn>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, mhi@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bin Yu <byu@xidian.edu.cn>
References: <20261216114735.115062-1-26031212453@stu.xidian.edu.cn>
 <816485a7-5705-4a8f-9817-c91e2e8daf11@oss.qualcomm.com>
 <20261217045157.134246-1-26031212453@stu.xidian.edu.cn>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261217045157.134246-1-26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxOSBTYWx0ZWRfX3guFeOCchBvw
 TQaKZwZR/P6pGYkWX1ZqGGEI3XFX79lynJaA+IDWSUpRMmr+AWmq5vBz356ucWIN0J6mRWMY+P6
 XR0kYzaTCqPQgtAivrraQMHtbWlumfc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxOSBTYWx0ZWRfX+KfvAPXC7tYq
 lz7C9DD3YWhXiP6gvjuG6EKp/POtpxPCMRxz/SLukk5AJimRg2HF6TRyxnPJ7C4wqMHnuEHnh/2
 JjjMBaB1lMR2xccQobS8lIj9YP9zN+T5GLsRvfM1f7EVjBGl+AObP3O8bWcpiSThqjXIgdnxhaz
 +d63OoIUyRTHc8zfud9NKddh2RhTD0ppXr3gpPT3DGa2ygnYYHc0siQaWJ7yMB+DCFICshwzDTq
 M+bcVVyL/Qri+7iLpLs4Xli59GhVAP2O58y54yPcoad9N6ownXXYEbb8P0NtJB1VJ9WWAT8PDZc
 AUJ2BOp8CR3osZQMJfSWrDG0r8Dy0L4Nu6ik/Uc03DkPV3hHZ66LSFx2rTU6X4SUqzF3cx/ANNS
 ywLnjUK/5OR1zN9np2ibFDSr0MLjuBpPaA5uYWcR0T0VjKD6moKbAxLGB4V5ct09jIz1TQhLSny
 V6zkWCOieJ6goNzfJrQ==
X-Proofpoint-ORIG-GUID: -Jsbwij_lK1VTpqd-nHsiX1eBxRbdh_5
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b236c06 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=z4VyFESXLXqdlsj-eHoA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: -Jsbwij_lK1VTpqd-nHsiX1eBxRbdh_5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170019



On 12/17/2026 10:21 AM, Xincheng Wang wrote:
> On Wed, Dec 16, 2026 at 06:13:45PM +0530, Krishna Chaitanya Chundru wrote:
>> On 12/16/2026 5:17 PM, Xincheng Wang wrote:
>>> @@ -1475,6 +1476,8 @@ static int mhi_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
>>>  	mhi_unprepare_after_power_down(mhi_cntrl);
>>>  err_unregister:
>>>  	mhi_unregister_controller(mhi_cntrl);
>>> +err_free_state:
>>> +	kfree(mhi_pdev->pci_state);
>> I would suggest to create a API in PCI core, instead of directly freeing here,
>> so that if there is any change pci_store_saved_state, we can just equivalent
>> in the new API, without touching all the client drivers.
> Hi Krishna,
>
> Thanks for the suggestion. I agree that since struct pci_saved_state is
> opaque, it makes sense for the PCI core to provide a helper to free it.
>
> On probe failure and removal, MHI only needs to discard its copy.
> pci_load_and_free_saved_state() would also copy the snapshot taken at
> probe back into struct pci_dev and set pdev->state_saved again.
>
> I used kfree() here to keep the fix easy to backport. vfio-pci does the
> same on its error path in vfio_pci_core_enable().
>
> Would you and Mani be OK with taking this fix as is and adding
> pci_free_saved_state() in a follow-up that converts MHI and vfio-pci? If
> you'd prefer to have the helper first, I can send a two-patch v2.
I am fine either way, I will let Mani to decide on this.

- Krishna Chaitanya.
>
> Thanks,
> Xincheng
>

