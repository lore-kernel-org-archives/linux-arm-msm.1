Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484251;
	b=3rcYXpPY8ZaTkmGyL3pzU+ok9BU/z7vq+aDDJr2lvEqqNzhIHfWQaMU04eExhZpb89T5
	 90q9wdxXVSa/T05qVrsRrsoP6glVVVLPxxWqYkrRNySWA8UkdBEvLKuPGmnTKlgg+JEJO
	 E5PoD5lehVevW4LmvblGbtH2Fw51VGR0LU25MrbY2fyGQ6dVraU5/roItnAmzmHFyR0zQ
	 0yc8iv83M0cU5IgRBBjWUKM1A/EkmBJttdXuhWwmdM3VNMojIiWIXEEeMfCBKzqDBezpw
	 /9chWajiKxwUzZFvvNbHMh3T46s3TxiED7n1RNHNcVVvNRN4EbPdk2lLLiwRtXbBlJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484251;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=//xmFSL3wY/CVpZ9vKOJoQugkDmuPNER+uyZnMiBAa0=;
	b=KwOpN4ZDZnlZSYdAKhqsxhwagaHESjGN/8L3en1kZ96q+GebnVbsDZOBeEaHVAjarRMS
	 XGz+8/Gb8bfErXCEnqXOsSfFnnY+LJsEC9mqU4fZN/0pDX8PoYKpe4u8vZuNIRX2q7z2H
	 s8uo7bda3HElC2n/7iJ6Hnf14NL+Gr7NeYcY+zi+IS7zte723x44CFLThR+DIfhKEhD4t
	 z/QXXhUTbMZ9ArTnPl0iz+Y92hV572020xguebUIvPqLbacjzDo8Y5UuKzpuxpsuziMOy
	 5HtJKqvXz5dXCZDFmxnydS42IGkQ2wvwouLZyYkVWuT2F0uA2xE4EA/iSQpnQ3HtPag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLsbvnkP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VJ2/iE+4";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33537606A321
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33537606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dLsbvnkP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VJ2/iE+4
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bRk72402210
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:10:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	//xmFSL3wY/CVpZ9vKOJoQugkDmuPNER+uyZnMiBAa0=; b=dLsbvnkPCC2RSwkG
	IFAr/o/GvXyO/HkEJ7xmjDRj/UtqTneOHI8GNeVKncZYUKHsJVtBNvmZopHz2ZOa
	ioTTKwf8QS10E27qjeYtEg2ch2b7VjNLKzaMxAWRQYUvaskFJK2RkVAEeet51zpo
	upSBn1RvIiLX0IiNqgrH/p0ogA3raORCm4UyPJ18fsfASwH7AiSM7R9oDOt1jQmj
	hMvSStiJTZ1tQW4Fp1iYhO2JcfR1/6T/DUvmTP9xW315kfGlHI3LtRdUdAxi3mum
	q3tmuVrJkRNpoBq+eIKybEh+PUhqqal1Jvpq7ksKyGaPfTQrYt4sBUWsZatt5dZJ
	vlsMSw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hggdsj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 05:10:49 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so320600a91.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 21:10:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797484249; x=1798089049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=//xmFSL3wY/CVpZ9vKOJoQugkDmuPNER+uyZnMiBAa0=;
        b=VJ2/iE+4Z5APDtk3jUMvuH5+wQzoyaODDg6CNiGdlfAD4ixfh2+gl9soZe6YVEJQ6I
         T5GT0C5KsCLb5l3v7Y/UV4bmI36btI9WYIHznk6KA6vYvQdjn3n+gCgc112jUTOxd8/a
         JMjsasOTMlop6Hue8esjdwPzBFPQDmSlbrzMhjJvHQsz2fsN9nx8zYsZRX0NvO/yyujA
         fkYEGbx8fJ2t2JvUcKQEo7A4uIWPERdmYY9gfur6hMfUC9Jj2HaU1LiUVaI/vG2pLNPW
         +KFdOmSwb0LBXuTTNUcjMyQrd/F5gjwctwTq5Qn9xLdji4Rc9veLhUR8ORZOUpRiyRqB
         loFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484249; x=1798089049;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=//xmFSL3wY/CVpZ9vKOJoQugkDmuPNER+uyZnMiBAa0=;
        b=LG3SNZecQBab3H2yQBTmjMBUKFkX2Bsbjpl8xobhtu6FJRKT6ilY0ivdH8AR+tvq5x
         0Z4jFZS2eTrdgCBszROaoxm7wiytejNTjPJWqkZKh065qU+VuAkPLKktPMmUA1T7o5Hc
         iv9v1SaYywSZLNJ17AedPIu1Tg/uu+7SjMr1CfCo7JMRFgsc21RBNVOQw0dmrkdmoEl+
         0uOBcBWfgl1b00IRexukFxSDVDgXsLlMqHCZoLWfCncnINqcR6Bmus1Sy6/OXlGzgC1R
         UUbs+aOzXKYZImE6cg6Yv4bUCF3fk9Ak8j12XfaK9duXRjnwkCvo26de+iAR6+YCUi9L
         9RgA==
X-Forwarded-Encrypted: i=1; AL+hErFeCZey4XUVsyV58wXu83guV8egaDViEQRTveQighRepMObQblMVPAnBwhu7yskB0t84G+WeY+8GEOiq5SC@vger.kernel.org
X-Gm-Message-State: AB4q+uEH8VosNlDlIM2LfkNoz6ry+X4eqM6I7IobPeIy3w1jEk/0i4La
	9j4mWx9LHmHL05eHgJr0zhBLkPXdr8gz21XCTvRIbK/nxMCJHKVUJYu6b1Rr1EMxaMLyKw51BQY
	Ckaf7L3QTx/maG/2LZynudgSoIDvAShUl2+/Vq3GlvdWTe6l089CcE535rLXjlvbUA3bR
X-Gm-Gg: AZFdTZdHushCHVr0gW7IiXe0LxATi7rXsQE63rQu/k5rJmHOsOC3WicOsMdujk/xNPD
	CTfN8YxKf+GmiMKuHwZq5UU7bRIYNaWiN8u3M0lqnmpV5rKIHc7FlUqOAoPDJaTU1ikTD0oydlL
	cfEWDQVDDyp1UG6Prtzgc5TlkfKW9hmj+0npQi4IO5YpdgOm45YYfg2Ob+R2kjG+ThOS05JUgGm
	lPkt3DxiCKwj6T4NBjrJFRxH7RAnz7/ygQaqwefm+G9ENBzK5RL8jyJijwZif3yXa823atF/VaS
	r/qwns1ZwoEITqD4u0sUGLKrH6Z6PcSX9KZ93aSVevAdku86NrVPRE1IsyCz4Wdp2wOVeAPWaK2
	t7h/0nOc32zaypPVbBiQAgdTni5EB6OwxEJx5H2UW8cA25/yahLdfIH3PPZn+NSM0vkX28pci1r
	Q/pzEmA1eXNaXQE5+I
X-Received: by 2002:a17:90b:3841:b0:3b9:60ff:efdb with SMTP id 98e67ed59e1d1-3b96f52ddc3mr588878a91.0.1797484248868;
        Wed, 16 Dec 2026 21:10:48 -0800 (PST)
X-Received: by 2002:a17:90b:3841:b0:3b9:60ff:efdb with SMTP id 98e67ed59e1d1-3b96f52ddc3mr588841a91.0.1797484248306;
        Wed, 16 Dec 2026 21:10:48 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79aed4dfsm6783951b3a.26.2026.12.16.21.10.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 21:10:47 -0800 (PST)
Message-ID: <f8d06873-0144-41ab-a283-831c936a2157@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:40:43 +0530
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
Subject: Re: [PATCH] PCI: qcom: Skip ASPM enablement walk on resume
To: Bjorn Helgaas <helgaas@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261216232153.GA2723569@bhelgaas>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261216232153.GA2723569@bhelgaas>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: LZpUaeS7LRf59MPJczoh22xCXa7RUh9C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyMCBTYWx0ZWRfX/idWakBoaTSQ
 gal9lgQNnDDn2hP1xzMS8qbKyiLnh/sLvbfYL6o/OQtyFJaJp90ZVL9HXcFcMCZbG5hdkRN7wGT
 oEKR+8E0V4UxWHfHZH0UOy/m3RLEuvjPwltLTSlZ4f6rkRfmYQBUcaXRZWk+o+NOtyBVTgR+G+r
 LgspvP3F58h9A/CRajBuX69ZaUfPqLZYtSjECLDjwCLdd9XiULRXebkuOtIxUosX9lbdY8o85A4
 ICjgsDIHaAmkWuAPsUYf3rgAR4Kk3BRHvwxAHgYvwgUODGrO/IQ6E2XuKgr9xS5/oGtVtaHZQy6
 PhmnXkYDXpEugIAuPR4PP60YhrMd+/kDf0rKsJfJ5XQnigwyfRr/jI6VLSh+2SiJuawc+70ybMO
 JwIYMjFBmRq2hXTY4rnxbT1OYPKMQiwNiBGa+V5bmwNOj2CF0xSmQxx8Bq4EY7cuBuCQ3rlgAG5
 7iwEySp1yExXNVGDbPA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyMCBTYWx0ZWRfXxiC4H68ykCOv
 ssesAoBnPSEJ92OqBBZD5LtKB5fZReq9Aw5NxnTHjHTxu92oRw2qrzOawI0ScHGRFyxZa6UGWLn
 dv/HSh1/6xegMkCMqB+VrohWGl5YdkA=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b236ed9 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=zn68OQBuKaFsmQ9XGhUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: LZpUaeS7LRf59MPJczoh22xCXa7RUh9C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170020



On 12/17/2026 4:51 AM, Bjorn Helgaas wrote:
> On Thu, Nov 26, 2026 at 11:14:34AM +0530, Krishna Chaitanya Chundru wrote:
>> qcom_pcie_host_post_init_2_7_0() walks the bus and calls
>> pci_set_power_state(D0) and pci_enable_link_state() on every downstream
>> device. It runs from pp->ops->post_init(), which dw_pcie_resume_noirq()
>> invokes on the resume path in addition to the initial host init.
>>
>> On resume, the PCI core has not yet restored the downstream devices
>> saved config space, so the config accesses performed by the walk fail.
>> With a PCIe switch in the topology this is easily hit, producing errors
>> such as:
> "The PCI core hasn't done config writes yet, so our config accesses
> fail."  This doesn't make sense to me.  Are there particular writes
> done by the PCI core that make a difference?  Can you clarify?  Is
> this really a timing issue, e.g., the accesses done by this walk
> happen before the devices are ready?
As part of system suspend pci core will save the config space and when device
goes to d3cold and comes back to D0, all its config space contents will be
reset,  so in case of switch when we want to access particular endpoint config
space, the DSP's, & USP's config space should be updated with subordinate bus
number etc, with out that config request will not reach the endpoint. Since in
this case restoring of config space is not yet done, we are seeing this issue.

In case of direct attach, this bus numbers logic might not any impact since it
always TYPE0 request and it will be terminated at the endpoint itself no
routing is required there.

- Krishna Chaitanya.
> Why does having a switch in the topology make a difference?
>
>> pcieport 0000:02:01.0: Unable to change power state from D3hot to D0, device inaccessible
>> ath12k_wifi7_pci 0000:03:00.0: Unable to change power state from D3hot to D0, device inaccessible
>> pcieport 0000:02:02.0: Unable to change power state from D3hot to D0, device inaccessible
>> pci 0000:05:00.0: Unable to change power state from unknown to D0, device inaccessible
>>
>> The walk is also redundant on resume: the ASPM link state is restored by
>> the PCI core as part of the config space save/restore. Skip the walk when
>> the controller is resuming, which is the case while pci->suspended is
>> still set at post_init() time.
>>
>> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
>> ---
>>  drivers/pci/controller/dwc/pcie-qcom.c | 3 +++
>>  1 file changed, 3 insertions(+)
>>
>> diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
>> index a6a0e3ecd921..bd1ffbf5c21a 100644
>> --- a/drivers/pci/controller/dwc/pcie-qcom.c
>> +++ b/drivers/pci/controller/dwc/pcie-qcom.c
>> @@ -1174,6 +1174,9 @@ static void qcom_pcie_host_post_init_2_7_0(struct qcom_pcie *pcie)
>>  {
>>  	struct dw_pcie_rp *pp = &pcie->pci->pp;
>>  
>> +	if (pcie->pci->suspended)
>> +		return;
>> +
>>  	pci_walk_bus(pp->bridge->bus, qcom_pcie_enable_aspm, NULL);
>>  }
>>  
>>
>> ---
>> base-commit: 647e1e846730c6aad27e9b858df292f5d4377f63
>> change-id: 20261126-qcom-aspm-resume-881010149a0a
>>
>> Best regards,
>> --  
>> Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
>>

