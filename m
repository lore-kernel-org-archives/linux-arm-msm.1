Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798106451;
	b=r6uRptHiIWm1/5G2FAaLKyivVpIKQZGLp2E05dNf7k+BJXldvnUBdECIIItcsfHoownh
	 F26iJVGBSFYCFIbSNhhbQTWBP107jWeChfn1jvweFNGgbByz+6uu9Z8bgGXKlSBo2DktB
	 Zave+Ko+d/ghNPlZU/xThRAt5PzqgrNblQ02tc+2VBuOG/02SxONOqt3A40TmUnut7Pjc
	 FjyKyjkxCHNrNhXxQjCaz3Y6kk3WtnB13Ju7xeSIDolFnmjydpmQiWCViCSEX/FP9cC62
	 AWIbZ/OMaDSMqcVQWfVrrmq03mewaQ6/NJYw9G7F4mACpE3ot+PoLTqHjTLx8518g4w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=t6jjSxvVsAUHkx4bULw8LLOQRQKUhjG6EFSkoWoYZUo=;
	b=5ln5AljK7afT12dT41PQtqClKchwpNVPD6y1wt7AIZnf4ILkBwg+LSY4DbA4yFjktsjC
	 voJeMqzHhdq9/NVry+D5ew2WDmFF9CnbLvyJ0iZESe4B+kyvGXJd/htEsCdUYEuRlEAzq
	 AtQBzyBUUY00/euR1egSDeSLzEdbFqo7hkqiVeWocL6dIC8tF4Yk+YpsFerbMkR7rotb7
	 aNVG6d1eritM4wyVXs82TtszWsS4BI97wtO3U7BH+3ZIryUE2kjtlRFhsL3WQguYwJ/9U
	 oJ2d9fGT/8lTY6AW2I93d+WF9gLnhOUo/cIYkYMwpH5nnIvXamjEdKjZRBK/771NjFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ka2uPxKo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I2zM0uRV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D4CA606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 10:00:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D4CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ka2uPxKo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I2zM0uRV
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93Pvc4139760
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 10:00:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	t6jjSxvVsAUHkx4bULw8LLOQRQKUhjG6EFSkoWoYZUo=; b=ka2uPxKoWkP6TN8q
	QsYw5VZsSlganmvxXvs5J7Gy6TmjEK5V/nlJwqeTGMA5SU9IumcGXtcZxfJDdcFc
	dCb7PheD4p+KYBHS1iB80+N1MsV/CW9Vf3HnMlkLXXAypvbpv4f555prim32TuWB
	S1JjGjoAvPdfyE/1X5kB0js+8SlgNxZrteM+Tba4H7sXqbSDEEMdEw1yJBuCIcUd
	DIT4VCtwzgcvu3Je+Z8cvxv8qPAQr4BrjfMuFIrhpUYOcQCNYYUveGo4DZ/htBPY
	i9WwOLNp4MZuLvobG/iv+X1ZIHvw3UVz1qF2msQ7pGWJDB9lR3Fen+5LbElrzFWx
	Y4m4tA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcem8aj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 10:00:50 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38ab6e9c69bso2259182eec.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 02:00:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798106450; cv=none;
        d=google.com; s=arc-20260327;
        b=n4NL6jO/isGhaaRu/8V2EmNRJTZ6RBnLDG9RXox7WuI+6S9gGQqIgKGAYPGLPofzBa
         ctev/PSw3aCH20EKUBN7FeVgybbDyXDxagWAiPAwYCbw2mf6vzEEPcrfQxZm01TTZWhG
         fMJMgwYrpleMsnkRjubbCCiz93bgUdghWgu7Dq5kpjrt4sKSv1oCpYjlBtOjV5ci2Khf
         6MhAv98S9o+kojhHE+QepF1nFStZcOFxWpagbkKCseMrr2omPqqJjwk/THoOpTrDI6ei
         z+aej3f6WwYu1FGZrU4JcrOZlUhHuuWMXd/8hMDPIyb2mhg8mh81SCOn/zOCqLc40sf5
         QCUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=t6jjSxvVsAUHkx4bULw8LLOQRQKUhjG6EFSkoWoYZUo=;
        fh=rANrN/3hk86umBrqUGW2ZzBMt7gwTX9yzOKnq8HOCOc=;
        b=eHpdFQZ4ZgyH/NlTPuqmKzu3gRTyxPZuCK86+sNw5JNoVIUta7gJh+xUUaMCgS+a1U
         IpRWoxJA9GtLuQ/NqqhUiGhFk2XiCOm+6syYMi/k5wrsqqgtAx2VaEKAFoSybLI1fjMC
         DFh388nMr9iZ78aMTP9blV9Vki6pzYkgSLeXqAYYD6sBdZvC59qyTg5an7nU0mNxpBSZ
         0haLcGSYxaBxLtWzcN9wkiykruOrxTr6GgOzXJdZbjkjZ/z2n3ItMgonHcEwxP4Ft1K5
         4idu69javAZ5lSEPnWgKctGY3S4dopi7VR8sU1UHE+lVJ/Jl7LjXG7Cg0pS10Ww6aMiK
         HH/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798106450; x=1798711250; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=t6jjSxvVsAUHkx4bULw8LLOQRQKUhjG6EFSkoWoYZUo=;
        b=I2zM0uRV1n+3W6sLAzBeCXgtUXxzXg/BiQgkQvW5iWQOYocowL4Hea6hiba2bccV5J
         3XxW7Ej7U2mBxs5amyebSqJTk8giXOefvTxdhRGuTSjoEZtfHpcbRt7YqsSdl2r6enHF
         6X2LK4cOXbrf1+L5OoOP5FlenUPPQyLOjdatHOX1epEZxPDhNThuClUWa3ydHhS5Ja8B
         0y9SiAnZT2GhpOsFPO3I7BT+Kgh1fIsw8vINrX6wNfL8lWiLxRySaaI0vieJyY0HKu6Z
         +Ejy6HXZIqi2NeRaO1z/0OtkZ7AOwjdzq5bZ6l1GXGRfdIWuGCv8Q1OMliz26zXqtTHF
         ZGFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106450; x=1798711250;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t6jjSxvVsAUHkx4bULw8LLOQRQKUhjG6EFSkoWoYZUo=;
        b=oMU3a1Rltfx/wJ9SseZye89fBUqYiirgHmJhMS/Kep0o5F8ECDUUDmNS54rGL/w9wM
         kG0+SrbBqJEtiR4PZqTkcVowfOTESA0jeDf8+KlYZwDdyfIDH8iUhEsxKBPUNWN932wa
         SmnFixCUPMCaXRqVhR1SODKgZjWRpdtRZDnfGi1qT1MgcvKGugooNYdYrGBKiusQQ6Au
         U8706CK7vCG6ZZSiCO8S31WCQ3HOrW4Bde3lfkCHVDcsJzJRKkrkyZ/RcwmNHw1F9wBc
         L2AzKFGaUp8+XvSmN1a1Jfg/gwaGRGb5PzOUNFM8I+2kJT18HDwBR/tamG2lvrg8H3rD
         qLVA==
X-Gm-Message-State: AB4q+uFzRThnCowVtloJiK16kzyTIiS94oHr5VPnLFKXMRlPl/xDAXu3
	4hcd2O1hY4shfVWlSdeVFqCtwReFw+Bzdr/OT/ra2pIhhNjuPDbUBeuqbUQQ2dzHnfH39sLPWzX
	CgM0h7tUj9/fnn8z9krQbY7R4q+rO8+/ueISyqGRpCVIT6AmMaoFhhWyetFDksrpeFtVCCT/6Pr
	5/Wnc+sP4rhBtWqkz/4nNZQjhJcYI1e4A3acncjecx9fo=
X-Gm-Gg: AZFdTZcYc5rAUFW732Y8U28mAJX/aaakCjyuaFPqF1//E2Yyorkr5bMf4K6LJdVXhgx
	v/F3xROIVxGPTkYBJANeNnFv940yCQiCOkNNwK0Dy++uxIkdQlfAR8aQ1v/OQhie/OIUFfrag1J
	NPZK1iY8NMS8IOrvU7cdYpBELLB7zeAr2k4KnAB6pbt0e0ufR8+GWsJQuM6UM+TIRSgg==
X-Received: by 2002:a05:7300:6d23:b0:38d:19f9:e12f with SMTP id 5a478bee46e88-38d19f9e351mr3573465eec.23.1798106449426;
        Thu, 24 Dec 2026 02:00:49 -0800 (PST)
X-Received: by 2002:a05:7300:6d23:b0:38d:19f9:e12f with SMTP id
 5a478bee46e88-38d19f9e351mr3573428eec.23.1798106448737; Thu, 24 Dec 2026
 02:00:48 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com>
 <20261224-qca6595-bt-support-v4-2-a83e8662037d@oss.qualcomm.com> <sashiko-outbox-287152@kernel.org>
In-Reply-To: <sashiko-outbox-287152@kernel.org>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 18:00:35 +0800
X-Gm-Features: Aa3M54oOiy0Xb9byJ4GnLmLVAGX0zZs532S4YF-qu8PkH2-hvFCAKaBBEAvm3HY
Message-ID: <CABEgwVNm2LF-xJYCCB6HrDR6-7kn2eSGHLSSrVTSJpt=v+bc3A@mail.gmail.com>
Subject: Re: [PATCH v4 2/2] Bluetooth: qca: add QCA6595 support
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2ced52 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=LoyTDu7J0RRH--95-vAA:9 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: tKVuUzD3Qbm4HaTD9-H53AQwVUkmkEWa
X-Proofpoint-GUID: tKVuUzD3Qbm4HaTD9-H53AQwVUkmkEWa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX0dlAuWxFjbiG
 Eur57MESex5uH18EgZhvysTWKd500RoLBNY91yPItuidZXXzszv9df47VbQEUVmWD3bqfIygRmL
 KvpeILPpbahtwUtIlH0+lLc+VTQl9hE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfXwn3D2xCQ4EtS
 FoXmavjcgdNZ24Maq2zNG3kCzW2rVtgpk4spnyX49/MoB8/B4axFmZ9TyP5VR8rb3+cn15nmxvS
 hBeoHPflB135w18iZVgmEDTYR1mjzvs06f4ec1RMCZdtf9D3rYfzxZVBhEYiAzd6m3cL7Jx0a5K
 UXtLDKCq4KXWCDIs9kqWafnJQyqGlc4nglbk0mPLRsD/jeOzsl/JOp2cLH4I5Jbnidjl6KlPRvE
 DLplb9vq4gCUaGP8v+y8eaxguEDoR0gLtCXM/MILuAdUJfU4/k/P/Y5MffHQaxPvPtxNu/FAn7F
 8RkTA50JeJOhQZ7Ac+sEz/8OExEfSd2wiV38yVIJpkZByy2Q9Dq3UtK2sTUXHN5Hx4m6i7HxOic
 ivsiaavZ/mA/Pze1R7hGSh5WoSmLX5mg+EEo5hxup5pprxrGg+VZlxviVcF26i6DmAG4tWWxSsg
 +PXYqa9/N4Gqt4+JBrA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240039

QCA6595 intentionally omits qca_disable_soc_logging(). SoC diagnostic
logging for QCA6595 is dynamically controlled by the NVM configuration
rather than being hardcoded in the driver.


On Thu, Dec 24, 2026 at 5:43=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] Bluetooth: qca: omit QCA_QCA6595 from
>   qca_disable_soc_logging() switch
> --
>
> commit ecc21d50e9da9479a0a587adbc22b83b175f8b71
> Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
>
> Bluetooth: qca: add QCA6595 support
>
> This commit adds UART Bluetooth support for the Qualcomm QCA6595 (Genoa)
> controller in btqca and hci_qca, including its firmware naming, power
> sequencing handling, and device tree match entry.
>
> > diff --git a/drivers/bluetooth/btqca.c b/drivers/bluetooth/btqca.c
> > index 2b186de8f64da..7cc55852002a2 100644
> > --- a/drivers/bluetooth/btqca.c
> > +++ b/drivers/bluetooth/btqca.c
>
> [ ... ]
>
> > @@ -985,6 +996,7 @@ int qca_uart_setup(struct hci_dev *hdev, uint8_t ba=
udrate,
> >       case QCA_WCN3991:
> >       case QCA_WCN6750:
> >       case QCA_QCA2066:
> > +     case QCA_QCA6595:
> >       case QCA_WCN6855:
> >       case QCA_WCN7850:
> >               /* get fw build info */
>
> [Severity: Medium]
> Should QCA_QCA6595 also be added to the qca_disable_soc_logging() switch
> earlier in qca_uart_setup()?
>
> Every other post-WCN3991 SoC disables SoC logging after NVM download.  If
> QCA6595 firmware enables diagnostic logging by default, leaving it on
> causes unsolicited debug ACL packets on QCA_DEBUG_HANDLE over UART,
> waking HCI_IBS and adding avoidable RX overhead.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-=
bt-support-v4-0-a83e8662037d@oss.qualcomm.com?part=3D2
