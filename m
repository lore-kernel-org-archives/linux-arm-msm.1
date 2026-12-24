Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798099661;
	b=Zbc1qQSI8Tf1G2Pk4Tlxe/u17AF80Vn7R0c5FncDcwK97OC6V3P76bXBpNqCqQo6Nxq6
	 zv9y81yI0/W2BzB4ZFr+vzo0sQBtpBubVjiTEiEezFY+aj+1UaU2xrRbk4NFko6ftD/fG
	 CronCI0ojDtgKpr/T87d2tr3sxeLfdZzZa/MAQUDgnqPJ14MlejT//vCcdiYN9WUit8Ei
	 /yCalscnUeksuT3sUIVX6c28DNo5xw75VaemGptsQ4qDuiDuFNguLS3niTQEb4RTX7VRo
	 E/xkiyta3KbXsC888gU1r1agcs+7gUYXVknTzgc5SekMW0Y4tmP/DjOd7UoDIUA5UmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099661;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VbhTIqIHWM54l+iDHCHsj9PS6QrcrRohzF69EkB/qIQ=;
	b=kyxuGXfn6UVikYTBZgCCRfj+4RkfGAfuFs0HV44z1yDy7pvxicUXKidFXdnUa+/GQ88o
	 +OhepgmwmMKHZ7OxQOffO3/VZPxjnAaYvF4xY8WFxToPRHQM64tci1wl/YW1S//7qsZ5q
	 59/R6UUFG9ubXVlN5W3wa72osbcK7kuGKEOwiqAIaHAVdLjr9usGAOtEVyyL+7S4ZJaxB
	 XKcElOhLmd/LGHNkZvZ3jEg5XPy+z5T7fayzu876AVWOzbxkmpaLjIdLB1Y+dSxxhKnRX
	 y3XGk4ndtpL/LkuKx+hVz72K061gNoloa4CW0yqD5n3sNoUGpimdBb0dxRsQSQTXTSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ktuy3KUS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="JD4JGR/2";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1CB5606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1CB5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ktuy3KUS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JD4JGR/2
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SSYx1696393
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:07:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VbhTIqIHWM54l+iDHCHsj9PS6QrcrRohzF69EkB/qIQ=; b=Ktuy3KUSn6Xnhs71
	lAvR7ky+Vi7gEZ1kNSmBB7QxavC12B9J748DXbMhH6Jrr5YPCJNurzPW8O3iba5s
	JdTgCDjPqPjDHTrf+SGC8fSfSHPkiFjQjgHiT0lNPId7bz6oEC9xf3qdq0ws6ocw
	uz2UgmfUZXyGhcc5gouG+3jv/HWe/IgiH8hVDTwHIaoDE3KFX9uisX2JYtKb6Mk2
	wQJtsQJ+E3XbdIxwv3dcxMNQodThZzg0F+4egIt05iO967z4TxQxSPitmmNig1TU
	aRvgQqRVIScVmQAf3fFsGkA1V4NYGgKdvsT+owxbxmmV+D28DdkDCm8dOO3fKIkb
	N5anNQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrb3yuv2r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 08:07:39 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so3691407eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 00:07:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798099659; cv=none;
        d=google.com; s=arc-20260327;
        b=MHYD4lCYUdPlIUm7w1JiIvood9dPIm157FDEDdeqIp6W1NJESp0uNF5qao/JrCojDz
         8A8Ws3Im7zcBOfyTTadBsILj5mAfn3MsxvgnFxDGun1lvsGcZvYqZgW/E1kDLjxoWeWc
         RPnMRC8GTQjCLyWG+ftPa592G+naCrvZe9UEfzVe9zB62TPpoRKniict/yf3afv6OQ7w
         OolDXPk7mngf2gUlPci2whSTDedez1gYS/0pdsDYrDnD9S4Wf4UaYmeN3KDoTrKea+KF
         XsUbz64fCRkvC7/NlfFKnYG/um0UlF8d0XT2BEcMnYharD2Hycjywt7N1qUAWRc6wOxY
         NzNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VbhTIqIHWM54l+iDHCHsj9PS6QrcrRohzF69EkB/qIQ=;
        fh=rANrN/3hk86umBrqUGW2ZzBMt7gwTX9yzOKnq8HOCOc=;
        b=FEm9ZcTbxF1owgFpyu8mo4KOhUcuJ1TQTBzux2K4Kq03AWJ8tlVXeGlL4nBDBRElGw
         0ZRGDdyHvVfRlikRoepKMJKz1CzQ8JppsW/ipkBZv5b6C0EgR65w/PL0DGN7BPrimi1G
         hznduRongoOS21/Vve/eTs/HiFADj7gMrjshtHwFE3zTWNFpK8EFJHmYaZbCiR17o7ts
         PsM5OB0Dym1dLyo0a68qHDbrdUmD2FaQxO5bkn0F10Et/rK007m3ml5Sim8o0cbbjzC7
         OsgisEYky3NYFS/bJxI1PbrC5UQZp6cnWFWHRt8505v8B+s+AnS2EtElgtz5qJEU6Rps
         FpLQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798099659; x=1798704459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VbhTIqIHWM54l+iDHCHsj9PS6QrcrRohzF69EkB/qIQ=;
        b=JD4JGR/2VA4rLXEUkAsPPRtTB6eIIClhzLRJmhKtAkmJyuu+xt5lshYVZbPOWiJjgO
         DQzUYx/XZHkmHyfc4cXAkTGgC51/IB6GnRPUXDDC+Rz1GXjPSGRyMBl1kTswrvMxpoS3
         ppOF0e/b85rZgPMVqolD49GJrCEtUzjmGwckf7cRx3SFVoDAtYywTxpuqEuKCUEVqUA7
         Jhaoaq/+IlZI5+1z76LoPhofZS/3S2PGnti13oD0v0IDhUOp+aMLODuvwAcpmw62qfuU
         w5sPUHduHNdnBpimyKoVX0hjlI3ypQxs9m5vdekyed0BDh6gKGUwP6NxEkM1mrw5ORIp
         wuFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798099659; x=1798704459;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VbhTIqIHWM54l+iDHCHsj9PS6QrcrRohzF69EkB/qIQ=;
        b=BveA7Chsd4JxNAuMG2+u9/hfuaqS7QPIFW6zNItHK2rpIQCN0MZC5gLjb+JsdPumn5
         n4opIEPxn83C8i4KmNwJWUsSKnJXyVEj8ukGYzmXmjE+0msfljvqa9AiA1xU4fSSEFhG
         Oem03QA2rIG9ABstufCmo2gLPy2gIgJUF+deIMGsfMk7lpSBJFpX/adNuFi8OdpMmRBd
         fvHrLwh2VhD2ph7lMai4F136F/F8bzckE1EnWElc+Mlr1Y8Z8kiVtrQU/Uf1+f2fLmOf
         yf+Iq9QYImHcNMEwJN5rDgngjwuQeEFOYYhKZPm+SDkdTfZC01WK8l8v7LZSY8N7EOCq
         NO7Q==
X-Gm-Message-State: AB4q+uGdQyU/VFhlmGRSgvWu4HP3B5mUBBK8pDFVFBASWnXpBuy6LESd
	AKXUsMzUm+qpT3YWxu/aU8GogFAs4MqIEQbONBq1M5fqmMfDj5I3EiS9y+qBpGLnVw9dLvsnIKt
	QXsh7BSgsH7k1MjHvdd06aYS0PjQpywiup4jWnNg8ouDcMj8YOxkSZLQJHuGYxfRiB97B/ix8F3
	0NFwTukkbs5QuCHSUiWuEw0904uml7ECRDKA3jJzU3mNE=
X-Gm-Gg: AZFdTZcR7S4RH885e0u1BtylARsbncR6gNDkpCOApNwhAgJESIw52bMnJEwmozyqZ1X
	mkKxeI0gCnPaDwum1SJQthnCC8M1lxnhYGJhabo6pQOuF+lgnRv+8aUQgOJ0RnsnHg2+YSeLJT7
	n4VLHmmGNqPUFV11Sd2n4hHAn2urtLfyZTcYLr/nCHhVnX7Z7PUyBEfmJeht1DuhJKwA==
X-Received: by 2002:a05:7300:d507:b0:38a:7bfd:91 with SMTP id 5a478bee46e88-38b182a904amr11585518eec.13.1798099659258;
        Thu, 24 Dec 2026 00:07:39 -0800 (PST)
X-Received: by 2002:a05:7300:d507:b0:38a:7bfd:91 with SMTP id
 5a478bee46e88-38b182a904amr11585495eec.13.1798099658743; Thu, 24 Dec 2026
 00:07:38 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-qca6595-bt-support-v2-0-7c2117cba675@oss.qualcomm.com>
 <20261224-qca6595-bt-support-v2-1-7c2117cba675@oss.qualcomm.com> <sashiko-outbox-287022@kernel.org>
In-Reply-To: <sashiko-outbox-287022@kernel.org>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 16:07:27 +0800
X-Gm-Features: Aa3M54pF0DGCWt4Ej7BSQN3XxFcFpNTD9oRNSG_VmaFtpMzvH2iLw9KqBSzNSbM
Message-ID: <CABEgwVNhovBL5dAVCE97df__v2zsoMh3-VgL13uoz-fOK6s-3A@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: dUvGZ7rKcjz3Vt2DZiDXkzv-9j_UFpsH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX3bnNu33batNZ
 VVrGtTAKmUTXjxyDntv2ms/oEq6mnn34/EOEUQyLJCGvvsmWi51Q6HxwgJ5s3ohu46WGEnQdnvG
 qOPAwr9z/g1qquTvfnLSZ6OYGhMPR45UU/UsvvKfpy/mhDrnPOed5A9Pw2U7GhRkNrfnY1BqFaV
 q5GU6FOD3PCGNr2tVcrW+weuRyYO67bFpKKpjmt+4FvdCimob1TRD+xKb5Tj8boTFAN139mDlrj
 Hy2pwm20f9seyiecE1FC+VQMboGnZSVDY23aQsIRrHNpkoIT1nHth1oo21bKINY25AYfBnFuBGw
 tIaJDv3exMR+iAPUdGiF7KnaAv96q+7+95yR8yFuTMYp6y3mIQKIeJIlq5zMZ5AVn1lzPoEGIP6
 eK+ceGsc+Z92ZjhSOsoscKg2Z7HgifjcPTMRQ3qP+ThVF4m8qlt+clEMiPk5be2YZP4MyIEyMJj
 y3/mG0F8158zjx1pO7Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzMiBTYWx0ZWRfX4TEwmLGO7mPB
 kcSEeSBcXgG3x2haZtziDqEvtHH54nb9utjePbfL+TxZ3BGxncSmQlWLHUoY5K6g4nshl69OpcF
 WK4CCqo+mve27NPqTM1atQNIzQzZPxE=
X-Proofpoint-ORIG-GUID: dUvGZ7rKcjz3Vt2DZiDXkzv-9j_UFpsH
X-Authority-Analysis: v=2.4 cv=c78+0h9l c=1 sm=1 tr=0 ts=6b2cd2cc cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=Id6OZTSu1CPwhTTulxEA:9 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240032

QCA6595 is currently only deployed in M.2 Key-E form factor. No direct
board-mounted configuration exists yet, so the exact GPIOs, clocks,
and regulators cannot be confirmed. The binding will be extended with
the correct optional properties when such a configuration is
developed.


On Thu, Dec 24, 2026 at 3:46=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: bluetooth: qcom,qca6595-bt omits chip power and
>   GPIO properties
> --
>
> commit acf87779987a27d45b155c99481de631f21211b4
> Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
>
> dt-bindings: bluetooth: add qcom,qca6595-bt
>
> This commit adds a Device Tree binding schema for the Qualcomm QCA6595
> (Genoa) UART-based Bluetooth controller.
>
> > diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca65=
95-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-b=
t.yaml
> > new file mode 100644
> > index 0000000000000..ee06a53ea26ee
> > --- /dev/null
> > +++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.y=
aml
>
> [ ... ]
>
> > +description:
> > +  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
> > +  Key-E form factor. Power sequencing is managed by the M.2 connector;
> > +  no regulator supplies or enable GPIOs are needed in the Device Tree.
> > +
> > +properties:
> > +  compatible:
> > +    enum:
> > +      - qcom,qca6595-bt
> > +
> > +required:
> > +  - compatible
> > +
> > +allOf:
> > +  - $ref: bluetooth-controller.yaml#
> > +  - $ref: qcom,bluetooth-common.yaml
> > +  - $ref: /schemas/serial/serial-peripheral-props.yaml#
> > +
> > +unevaluatedProperties: false
>
> [Severity: Medium]
> Should this binding describe the QCA6595 chip's regulator supplies, clock=
s,
> and enable GPIOs instead of assuming an M.2 Key-E connector?
>
> Because unevaluatedProperties is false and only compatible is listed, any
> board integrating QCA6595 directly outside an M.2 connector cannot specif=
y
> its supplies, clocks, or enable-gpios without failing dtbs_check.  Requir=
ed
> hardware properties also cannot be added later without breaking DT ABI.
>
> In an M.2 Key-E topology, pwrseq-pcie-m2 creates the Bluetooth OF node
> dynamically and qca_serdev_probe() skips per-chip resources, so other chi=
ps
> in pwrseq_m2_pci_ids[] (qcom,qca2066-bt, qcom,wcn6855-bt, qcom,wcn7850-bt=
)
> still document their full chip-level hardware properties.
>
> In addition, commit "Bluetooth: qca: add QCA6595 support" relies on
> enable-gpios and clocks in qca_serdev_probe() when probed without an M.2
> pwrseq handle, both of which this schema currently rejects.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-=
bt-support-v2-0-7c2117cba675@oss.qualcomm.com?part=3D1
