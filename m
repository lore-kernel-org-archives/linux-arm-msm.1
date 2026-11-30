Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796042987;
	b=RdTeaAfNK8OW8YjKpNOceFAFKIdR9gRwaRXkhZnYsEVD0jh2dSII9mX/BqJ6ZRnjYSpP
	 PoVa6f2n/34oGmQE++tKPPO/xTmo5/EP3pZ6D3yBFxzIWL0TCioL0lBJOdZYgnfONnRNa
	 XF/f8cZhnVcnGV/IDe5b433mKgxOjDPGnTGD3hQa7Q549330Sy5sOm8oV79x0d+F4IFBk
	 AVwSS4yxyrMg0eSFQPqrmRNM0mNr4+3V2EXZEpENdQ6AAvTbXMtPBMI3jgkH9DJ3bp3DM
	 KT/v6S0apG50k8CGaMFWKXJDbO8+jNn4YCb01NRE2LMDF1akBceoCjij5ej0hMpxS3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042987;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v8aNKEBdQXSy35IPYiBHJ4c3xqk4K1XVDGDt7rt2GEc=;
	b=hY/2zFfVyMoutkNyJJZGc+LJbkzpzxCB1PYZRj2EOZPesyHqjpKgJ14gEbehQDtvKcI3
	 c9i2qcAl8i/lO+bZeOaO1B2bhGovt5tLSzifvdXuUDdd2fvK4fmD6fd2SQbctwmoZz4ZM
	 tp9qfY8pw0rSmMXboKdYttV4Qv+Pr6ZN4peGCQ9IzjNAPWvEa16NoV63+P3BLKDYSmqsf
	 YBoWZoWDczDMHPZR9B5k/3VBjDereMrD4j7CORnnt+GjvWs1KHL39NNm72nsAkAIxEaa1
	 7MFq4D+14DvUm4PRXAuhzIUn61eJQqMCkTVcKly1p0EhQSzMz3TPfQIXUBPjjKIySVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VV42c4pQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wk3Aiu7M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1DFC606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:49:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1DFC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VV42c4pQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wk3Aiu7M
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUB4c473431580
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:49:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v8aNKEBdQXSy35IPYiBHJ4c3xqk4K1XVDGDt7rt2GEc=; b=VV42c4pQ5ySRfk7z
	TynNqIupS0JoId4x9wIvQEVKmRaramMkUgcSNN2OkwEdQZUZE58oRvXTJRsk7lMm
	ncggOFF8U8sVVHOh23/IFOVSq1BS2LN9LHV8zk0r1arQZnB83c3tEgsPjoMXiimg
	NMzdJAtvVfp54k6woR8YmBr7GklvYoxUf7eWT04RFWKgU2XivFuzeZwn4A5RFfAb
	xBW790Epp0Yyhk/t62yLj7ovARTWNR/ZjGtcx8c5wZxSMydB9BSvmo3rBZwRysbI
	l2vqqgE0jBg8IHamdOVbGYddyGH2xKi9hGFEyB9kkmdMp+wreC5jhFNfb36JDVt2
	cmHA4Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j97xygcdm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:49:45 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495c71055bso1017278185a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:49:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796042985; cv=none;
        d=google.com; s=arc-20260327;
        b=W+R26J9HFtitgRwJu4Pj3L8aXINlQzEDGwz1g3rBeBpShy0Pfq/yP9oD/WXnTGP6LR
         IyBrdJIF2zqH7RAfeayRK091vMOJRTaH/DUrOTfcmOvGFwoFRvG4L0hh+O9gE4ZbOnvQ
         BimXhcOqk21hOMKIg0q/8yDG8MAqYFbVFvD0Ap2ruLf6/qQenT2pFxnxNPVK1b0TfiFe
         K+j/y5x8A2ZJyvbS13Dr5T0nzgDfh3i6ROpPBgffAc6mG1yNj+qO3GfNZtmRdVmHhfFW
         sxqRiHS4LptVvLfoAhdZ/BPkKJe8zmdmd2/lRsOO7KOOJGfIvIwK/u7B+9w0zKUe5NRN
         Om1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v8aNKEBdQXSy35IPYiBHJ4c3xqk4K1XVDGDt7rt2GEc=;
        fh=CkPCMbDCh4jnmzzyFSp/upUB5GKvXSfj2FXZA2EqZdk=;
        b=Nt1hwdzysuLIpaCpHVR8JSiLcDg8oSOVe1m3jaWPI0VlTN+APCV8uTvfag5K4v86Nx
         cqEaMXgf1unEl8gcvK92Lba1fL1viK3wyCIcZU/NUVKyiQqcr5tDsifww6llYYt0tgBE
         0FtSgyzHPeFT5KRwnedztejGAVm4IuujrJaPA381MSDBIm0NFpmE2lh7CtubILGeVWIG
         0kOUcXIDDfwntgiQxDC9huXX24Hc+Gz0Kunkw36t8+bjX0ImzbAN9rxGwEJLUblCT7/d
         JCeXbnLHlPwMolRCuy6IBXE9QN+dfMSiOX6PbJGHligM6bOima/y9cRWo2E/SRZIYGKg
         uj3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796042985; x=1796647785; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v8aNKEBdQXSy35IPYiBHJ4c3xqk4K1XVDGDt7rt2GEc=;
        b=Wk3Aiu7M8VK2owAmGlxgNSjWJ5eeLpr6nXoojg4xPUlJWxZb1su3OyrlKD4RiSLXwp
         eKUbzqaURhRqF842rEeiM4hY0N8lpJBsF/Kb+tDNlxuba2lqv/d5ZYyU8BatSSTkJP6j
         cgZNunfMzMJZpN5fX8mZjtImSSZ/+KUbqoMR2Y1iKxRrBy3aGv3wgb2Zfa5frOwWYztJ
         EkfkpQj2LwDBmcv5wNqfSax7UVJpeddHdn3OKrlN0gYWPSpblOXbOZOoecKSX8OfTl9E
         M6ZLCA7nwdIFCH8mrroPAbJXhj9gHjr568nGQfpy0qlZHRufmt2nhEVsYs+ZwVXFq5nj
         Vbzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042985; x=1796647785;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v8aNKEBdQXSy35IPYiBHJ4c3xqk4K1XVDGDt7rt2GEc=;
        b=hgozvTjoOsz4t3hER2eXm/1+bXFCTaurjklQnZM26iAAFlPRS2XTHV/tyj+MarSbnH
         dA2GPXtg1TbwGahOZeQYftQm4hEFrRwX1Hdlve2CmMQU2yS5lp6ls+7twsVbNmQT/jiC
         ARtR/wU5ZcpPtbmjQvfA5vUH28wZ9JMJcHkl3IXtlqmvsN9uk4IF0/3DsEcDB2LplT90
         N6goEhgAIKONkRhrCxtU59v9HKr3fOyQ/rSbKdLZDWPhYSRQdB+l+Ekov4Vviw5SiLPU
         G8cq6cQJ9DW722YmDdIC8+tLtFrVCuY0wofFD0eT7bjd0jgHIyyS036Z83fPZcdKn/uU
         /0tg==
X-Forwarded-Encrypted: i=1; AL+hErEmmBmYlSrV3zgwnywDCFx+PVoDq6ovzVKVhzmf4SVZPaHJvjEkdt5gK/tCA+ZSsaW6JSUv6VyGzpcB5Hsz@vger.kernel.org
X-Gm-Message-State: APuU4Z+ixRtY1m3sH8yokUEFzieNkA7Rn7F8c417WA7NttUksUwkaBBk
	BOkdmN3SgrI2YS73HcilUnABamOZTNtBI5kpEiLCg3sCNalsS9qGKWumpKjYFETBXYfNN5w38vu
	8aYd3RrJXm1pxX3+ri3kzgTZzYJM48UpGAYpZTh4Jg/2MXnPX6EmfCft6Wgw712XW5Fkhfq5ejQ
	1Bo54JasLUzPfIr0kDjN32U1tp9dzSbo67XkargezigWc=
X-Gm-Gg: AZFdTZdeumJhi0XkyaojvtlZNiAdt4gA3OoqzWcLlqJf6KAc7AGqkLMufV38zhZqSAV
	+12nRzsthX4MfVO/pk8Jdp4ETeDYlZExpf2DY30upTpeliXJGFTrX6KPE03X0HBs4jbBKyrLq2M
	7GYaoo1tbCINopjPwwxEIctSwipq1hQAHMAI468q2EF8yPmPjlBZf2jc9CHpwrOnai0DkZyuHkj
	CeNl1JgaSaPYlF825yceXgeqRNmuRAaGypJPMlPa8HjzRSTeF6MmAngPDhlBrU1Aqbr26kESdQl
X-Received: by 2002:a05:620a:2a0a:b0:93f:43a4:a47e with SMTP id af79cd13be357-949bab1dadamr6430037685a.43.1796042984692;
        Mon, 30 Nov 2026 04:49:44 -0800 (PST)
X-Received: by 2002:a05:620a:2a0a:b0:93f:43a4:a47e with SMTP id
 af79cd13be357-949bab1dadamr6430031885a.43.1796042984159; Mon, 30 Nov 2026
 04:49:44 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-pci-m2-bt-rework-v2-0-922fcad88987@oss.qualcomm.com> <20261130-pci-m2-bt-rework-v2-1-922fcad88987@oss.qualcomm.com>
In-Reply-To: <20261130-pci-m2-bt-rework-v2-1-922fcad88987@oss.qualcomm.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:49:33 +0100
X-Gm-Features: Aa3M54pagOPjCVT2WiF6qkj-c3OnvQn59SVxCq4ZxSroQepLu65lz54Jlj3wse8
Message-ID: <CAFEp6-2SAWPA769f-wtgsG9bYv+vr8DAVM4ohURmWmp6huqNPQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/5] Bluetooth: hci_qca: Add auxiliary driver for PCIe
 M.2 modules
To: manivannan.sadhasivam@oss.qualcomm.com
Cc: Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Song Xue <song.xue_1@nxp.com>,
        Alex Zhou <alex.zhou@nxp.com>,
        Amitkumar Karwar <amitkumar.karwar@nxp.com>,
        Neeraj Kale <neeraj.sanjaykale@nxp.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, linux-pm@vger.kernel.org,
        Wei Deng <wei.deng@oss.qualcomm.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Rahul Samana <rahul.samana@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX1qWLwZtGsKKt
 GY5cTuoRb5bmAC8sC3jI+3+o6YyElXuJowHra37ID5MYUdX0jsyKn1Dl8secUCzUqBRQWij70zM
 8B+jzTWUHeTtA5UluIuJYqrNac+3wa3+w2882K25UAAdvu6qIBbkXjN7b/xQzyCIHWlZoD+7dVz
 5H6h/x1hzkcjG2WrIrP+iCEwjzYyGWOSq/nySPa80nUU8AGPmXlOnGtPj5Eb0oqLTIy+0YNC3mf
 NVew/Oh/7Waw3zdaHu98ZG9WpIty6tEWvyAzOunv3XDN2vdgDg5qdn5L0DSvCahpoorLe1jyjNI
 22GujxZiGJtZyyEgeBUMBkWCk9zIylr20DEt7zLa9rnsPz5lzFSCVDWm10PkjuhNtlB9mky7J8L
 9mKK25srHnhd9XQ3rGHp6uvuaU030hSyymQMbFLFLGwSD9mPavyRLJ3UwQ7jvcE0YKjTf+ntVJd
 a8Maw9AOWld0bcVpPxg==
X-Proofpoint-ORIG-GUID: bwgPzAJybiEInUgAw6vtW7x4StycRlvf
X-Authority-Analysis: v=2.4 cv=PscG/AM3 c=1 sm=1 tr=0 ts=6b0d70ea cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8
 a=tsv5VXHJZBG5pcxBhgUA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MCBTYWx0ZWRfX5cCQILmsjeER
 lDncSnlQa4kaFdZAyOLx/Tx3HLJb1remX7eU/7XcOH1bmN/1v66mVzY/aJttwxjsBoda2gD0Oye
 e82QWHZA3P5teATG6htx0uvAQNbexsg=
X-Proofpoint-GUID: bwgPzAJybiEInUgAw6vtW7x4StycRlvf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 impostorscore=0 adultscore=0
 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300050

Hi Mani,

On Mon, Nov 30, 2026 at 1:20=E2=80=AFPM Manivannan Sadhasivam via B4 Relay
<devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org> wrote:
>
> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>
> The QCA2066, WCN6855 and WCN7850 combo modules expose Bluetooth over
> UART. Since these modules are attached over PCIe, these are not described
> in firmware like devicetree. So these modules are discovered at runtime
> over PCIe by the power sequencing driver, which allocates the UART serdev
> and creates an auxiliary device carrying that transport and the power
> sequencing target to power up the Bluetooth function.
>
> Add an auxiliary driver that binds to this device. It reuses the serdev
> provided by the producer, brings up the controller through the existing
> UART transport with hci_uart_register_device() and drives power through
> the sequencer obtained with devm_pwrseq_get().

The mechanism being introduced does not look Qualcomm specific. Other
Bluetooth vendors could ship M.2 devices exposing Bluetooth over UART
and use the same discovery model. So perhaps the generic plumbing
belongs in hci_uart.c or a dedicated hci_aux.c instead of each vendor
driver implementing its own auxiliary probe?

>
> Add a shared header describing the auxiliary device so that the power
> sequencing driver and hci_qca agree on its layout.
>
> Tested-by: Wei Deng <wei.deng@oss.qualcomm.com> # QCC2072 over UART
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>
> ---
>  MAINTAINERS                       |   1 +
>  drivers/bluetooth/Kconfig         |   1 +
>  drivers/bluetooth/hci_qca.c       | 105 ++++++++++++++++++++++++++++++++=
++++++
>  include/linux/pwrseq/pcie-m2-bt.h |  38 ++++++++++++++
>  4 files changed, 145 insertions(+)
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 09713dc4c6a7..d670f691b6da 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -22219,6 +22219,7 @@ S:      Maintained
>  F:     Documentation/devicetree/bindings/connector/pcie-m2-e-connector.y=
aml
>  F:     Documentation/devicetree/bindings/connector/pcie-m2-m-connector.y=
aml
>  F:     drivers/power/sequencing/pwrseq-pcie-m2.c
> +F:     include/linux/pwrseq/pcie-m2-bt.h
>
>  POWER STATE COORDINATION INTERFACE (PSCI)
>  M:     Mark Rutland <mark.rutland@arm.com>
> diff --git a/drivers/bluetooth/Kconfig b/drivers/bluetooth/Kconfig
> index b18482b5677f..c77f526495e5 100644
> --- a/drivers/bluetooth/Kconfig
> +++ b/drivers/bluetooth/Kconfig
> @@ -258,6 +258,7 @@ config BT_HCIUART_QCA
>         depends on BT_HCIUART_SERDEV
>         select BT_HCIUART_H4
>         select BT_QCA
> +       select AUXILIARY_BUS
>         help
>           The Qualcomm Atheros protocol supports HCI In-Band Sleep featur=
e
>           over serial port interface(H4) between controller and host.
> diff --git a/drivers/bluetooth/hci_qca.c b/drivers/bluetooth/hci_qca.c
> index d51db761f5a6..1212520ab6f0 100644
> --- a/drivers/bluetooth/hci_qca.c
> +++ b/drivers/bluetooth/hci_qca.c
> @@ -16,6 +16,7 @@
>   */
>
>  #include <linux/kernel.h>
> +#include <linux/auxiliary_bus.h>
>  #include <linux/clk.h>
>  #include <linux/completion.h>
>  #include <linux/debugfs.h>
> @@ -29,6 +30,7 @@
>  #include <linux/acpi.h>
>  #include <linux/platform_device.h>
>  #include <linux/pwrseq/consumer.h>
> +#include <linux/pwrseq/pcie-m2-bt.h>
>  #include <linux/regulator/consumer.h>
>  #include <linux/serdev.h>
>  #include <linux/string_choices.h>
> @@ -2920,15 +2922,118 @@ static struct serdev_device_driver qca_serdev_dr=
iver =3D {
>         },
>  };
>
> +static int qca_bt_aux_probe(struct auxiliary_device *adev,
> +                           const struct auxiliary_device_id *id)
> +{
> +       struct pcie_m2_bt_auxdev *bt_auxdev =3D to_pcie_m2_bt_auxdev(adev=
);
> +       struct serdev_device *serdev =3D bt_auxdev->serdev;
> +       const struct qca_device_data *data;
> +       struct device *dev =3D &adev->dev;
> +       struct qca_serdev *qcadev;
> +       struct hci_dev *hdev;
> +       bool controllable;
> +       int err;
> +
> +       data =3D (const struct qca_device_data *)id->driver_data;
> +       if (!data)
> +               return -ENODATA;
> +
> +       qcadev =3D devm_kzalloc_obj(dev, *qcadev);
> +       if (!qcadev)
> +               return -ENOMEM;
> +
> +       qcadev->serdev_hu.serdev =3D serdev;
> +       qcadev->btsoc_type =3D data->soc_type;
> +       serdev_device_set_drvdata(serdev, qcadev);
> +
> +       qcadev->pwrseq =3D devm_pwrseq_get(dev, bt_auxdev->pwrseq_target)=
;
> +       if (IS_ERR(qcadev->pwrseq))
> +               return dev_err_probe(dev, PTR_ERR(qcadev->pwrseq),
> +                                    "failed to acquire power sequencer\n=
");
> +
> +       /*
> +        * When the host cannot gate the BT power individually, treat it =
as
> +        * always-on.
> +        */
> +       controllable =3D pwrseq_is_controllable(qcadev->pwrseq);
> +       if (!controllable) {
> +               err =3D pwrseq_enable(qcadev->pwrseq);
> +               if (err)
> +                       return dev_err_probe(dev, err,
> +                                            "failed to power on BT devic=
e\n");
> +               qcadev->pwrseq =3D NULL;
> +       }
> +
> +       err =3D hci_uart_register_device(&qcadev->serdev_hu, &qca_proto);
> +       if (err)
> +               return dev_err_probe(dev, err,
> +                                    "failed to register hci_uart device\=
n");
> +
> +       hdev =3D qcadev->serdev_hu.hdev;
> +
> +       if (controllable) {
> +               hci_set_quirk(hdev, HCI_QUIRK_NON_PERSISTENT_SETUP);
> +               hdev->shutdown =3D qca_hci_shutdown;
> +       }
> +
> +       if (data->capabilities & QCA_CAP_WIDEBAND_SPEECH)
> +               hci_set_quirk(hdev, HCI_QUIRK_WIDEBAND_SPEECH_SUPPORTED);
> +
> +       if (!(data->capabilities & QCA_CAP_VALID_LE_STATES))
> +               hci_set_quirk(hdev, HCI_QUIRK_BROKEN_LE_STATES);
> +
> +       if (data->capabilities & QCA_CAP_HFP_HW_OFFLOAD)
> +               qcadev->support_hfp_hw_offload =3D true;
> +
> +       auxiliary_set_drvdata(adev, qcadev);
> +
> +       return 0;
> +}
> +
> +static void qca_bt_aux_remove(struct auxiliary_device *adev)
> +{
> +       struct qca_serdev *qcadev =3D auxiliary_get_drvdata(adev);
> +
> +       hci_uart_unregister_device(&qcadev->serdev_hu);
> +}
> +
> +static const struct auxiliary_device_id qca_bt_aux_id_table[] =3D {
> +       {
> +               .name =3D "pwrseq_pcie_m2.qca2066-bt",
> +               .driver_data =3D (kernel_ulong_t)&qca_soc_data_qca2066,
> +       },
> +       {
> +               .name =3D "pwrseq_pcie_m2.wcn6855-bt",
> +               .driver_data =3D (kernel_ulong_t)&qca_soc_data_wcn6855,
> +       },
> +       {
> +               .name =3D "pwrseq_pcie_m2.wcn7850-bt",
> +               .driver_data =3D (kernel_ulong_t)&qca_soc_data_wcn7850,
> +       },
> +       { }
> +};
> +MODULE_DEVICE_TABLE(auxiliary, qca_bt_aux_id_table);
> +
> +static struct auxiliary_driver qca_bt_aux_driver =3D {
> +       .name =3D "qca_bt",
> +       .probe =3D qca_bt_aux_probe,
> +       .remove =3D qca_bt_aux_remove,
> +       .id_table =3D qca_bt_aux_id_table,
> +};
> +
>  int __init qca_init(void)
>  {
>         serdev_device_driver_register(&qca_serdev_driver);
>
> +       auxiliary_driver_register(&qca_bt_aux_driver);
> +
>         return hci_uart_register_proto(&qca_proto);
>  }
>
>  int __exit qca_deinit(void)
>  {
> +       auxiliary_driver_unregister(&qca_bt_aux_driver);
> +
>         serdev_device_driver_unregister(&qca_serdev_driver);
>
>         return hci_uart_unregister_proto(&qca_proto);
> diff --git a/include/linux/pwrseq/pcie-m2-bt.h b/include/linux/pwrseq/pci=
e-m2-bt.h
> new file mode 100644
> index 000000000000..39e7475d7962
> --- /dev/null
> +++ b/include/linux/pwrseq/pcie-m2-bt.h
> @@ -0,0 +1,38 @@
> +/* SPDX-License-Identifier: GPL-2.0-only */
> +/*
> + * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
> + * Author: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com=
>
> + */
> +
> +#ifndef __POWER_SEQUENCING_PCIE_M2_BT_H__
> +#define __POWER_SEQUENCING_PCIE_M2_BT_H__
> +
> +#include <linux/auxiliary_bus.h>
> +#include <linux/container_of.h>
> +
> +struct serdev_device;
> +
> +/**
> + * struct pcie_m2_bt_auxdev - Auxiliary device for the Bluetooth functio=
n of a
> + *                            PCIe M.2 module.
> + * @adev: Auxiliary device.
> + * @serdev: Serdev device representing the UART transport. Allocated and=
 owned
> + *          by the producer (power sequencing driver).
> + * @pwrseq_target: Power sequencing target the consumer requests to powe=
r up the
> + *                 Bluetooth function.
> + *
> + * On M.2 modules exposing Bluetooth over UART, the controller is not de=
scribed
> + * in firmware. The power sequencing driver detects the module over PCIe=
 and
> + * publishes this auxiliary device so that the Bluetooth driver can bind=
 to the
> + * pre-allocated serdev transport and drive power sequencing.
> + */
> +struct pcie_m2_bt_auxdev {
> +       struct auxiliary_device adev;
> +       struct serdev_device *serdev;
> +       const char *pwrseq_target;
> +};
> +
> +#define to_pcie_m2_bt_auxdev(_adev) \
> +       container_of(_adev, struct pcie_m2_bt_auxdev, adev)
> +
> +#endif /* __POWER_SEQUENCING_PCIE_M2_BT_H__ */
>
> --
> 2.53.0
>
>
