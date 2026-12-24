Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116569;
	b=Hoq4m9VktHb+49shrG9Im7t+qyJChYoAsiV+aBwhbhd5pmkhHXJaGGQ6QOWkwRmz6o2C
	 Z92/h2K4X3Rc9DHPzbXxAUpN5+j4DglERbuWPD0xB+XyqaivH+Qz+4Iadb+GjNMfK4dFv
	 eB5DHyTGXbDCDJU87yzP8LMkq+3IHpcDww3LePFhOguXaHanJebyMK0arv3BP551XOD7d
	 wF/qP+skfM+VKbYJQT4Lm/oo3a42y57tiH6UIPpeZc/6MC5pTRe/2/jQ/QSDvkw0Ax+FE
	 Uf2jlmwlSD5/0DGegIb0avlrswCfDPYE2fRuO8DZBJTlA43QEKFqIdP+b4Xs6IYD1zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116569;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rPeVEumH75HcMDBLUcgBPqgYj19H67C3depokDh5z2U=;
	b=01bovQGbVXl1nE0ryLGa8vyNfHpJkn/a78bkkExkAWCDT4fywrqM/lWP4YQQcp5BGzkU
	 jARbwHM9PYM7IfT4PxCb9uKGaW92e+OshWXMkT8a0DjA1C7MpH5JFV7iI0tfqtQjWI1ld
	 AJ5crEySwR9YoU127B5cbPjhFglFKvjLZ5nzWj4uHEsO0w83WeszX/On+c7liB2NQDxAj
	 tylCaSoqt3GUN7uk4Rt0wfRfh9hs04XI7kVOG5+ilsZyLGcHXyWvM+nN4rn4ciJmtoYKf
	 0JcBUXm01Wn7pvQWhtjIAO9W53zI9dzxzyhUV1FnBnaJQrCcI2GSmuUaJhvG12U9vOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXu97G33;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aq91AJe7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBD3606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 12:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FBD3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXu97G33;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aq91AJe7
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOB4OAt1024893
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 12:49:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=rPeVEumH75H
	cMDBLUcgBPqgYj19H67C3depokDh5z2U=; b=TXu97G338fhY6/aUNdTDT0HiuQa
	mSGzZu0yfvXPg1Pzn4sicN7/ip06wC+bHeE25Uqjbcaou0djGezwQK6bNki8ylYQ
	X1ZisM6dGqPATh3itkW/sl9cZhnduPt5JZ5bZdAAge5gOKHHRbMedkKgeTbqiacS
	Co+2+TrD+Bp33K6DbABRxuRpg1KSj18LYGOKFhkBCgaVryFmwogaeyOEG8Lw3Hv4
	XZaqU8lck6b5V2P+q3Gt3mrg9INsDq4uiB901buZqlMXn92x4vlawDaWhP56IHLV
	QkRmpgCeuD4aI9hkLBosFvuJ5/T/gYu6L0ZobVSADRsaeEJvUFY5/RmvawQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26w88dy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 12:49:27 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bb7cf46141so492637a91.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 04:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798116567; x=1798721367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rPeVEumH75HcMDBLUcgBPqgYj19H67C3depokDh5z2U=;
        b=Aq91AJe7As7HRC+5Xyt39Og2sBH9Y7B5a3kTMNYD4d22c1Sm3TyR7HHwVCLuyvqwsv
         V9xKezVptrygqpGGqRVSTpfuOxMFClrd7AsDRxMeLj0zHaz1D8NaDSN1l6BR44ROt9+U
         4xThhVHqGy3bmx7dcztGUk2Yvmfa4a4b8Da4MX9f8X1aac4ikyZj7uCBdcTr1L3i74Qo
         +A54kKvQ01Uu3tjjzKoqJsKKumMb9HNj7RiDfmcVE77FK46Q3oESXIJHOd2akIR+0GxQ
         FfwnPgRdpJQfrzVB0sge4lpsc+mwaxHwrBOgDqMGklId/nK8Aw76Ft0IeJsJIRu3FI3w
         wEbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798116567; x=1798721367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rPeVEumH75HcMDBLUcgBPqgYj19H67C3depokDh5z2U=;
        b=dG2wHUEbvlUm8Ly48U3A1QKIpTfRXNX1I7p0nlpED+EpGpH9au22o4FEw8KldkLkC6
         A6hpd+sMRGdEe5AedzHS6+vfqT4fdzt7GBTIMbu3R/lqcII8X0JOaUfynKBVt9Ny9+v1
         6eBEI6xtGli1U59FIdELTQzvkJVgg94jAwj6yTLvuDxUE1YMjRtERNK6OZ0agTrdpO7B
         9CzpPYW0wPyIW6WHfcJ5yAF1zu9Ix+u7A/SjqKt2x0nuOVSRTHqtlKrgH3Y5ZIwzlblN
         r9hvKKZWrff2BzjbX/whZy1Mc5/6lZSfLARr2k9n+ZcU4qWA7VEtk8qC/mOAfpqxZf6b
         JDcg==
X-Forwarded-Encrypted: i=1; AL+hErGZFBWBD6SqpSwKO10w3/5C3/cpdhSK94l4bKEzUCnHFEomi5KFOxSTmi9RlrQjmI+HQq7YDt6X8t2OLdyp@vger.kernel.org
X-Gm-Message-State: AB4q+uHHW79qtxjA5N0VRs94UO0uzRk3uil4nmiEZRvFgK4GVzQlR2O7
	uabtOfGS7F/fuVjE0V/7qrUfn0noFzWnzEpF9S0FLtz4A7DQyKygt6YNaEpBKenyu/viXJgdLxP
	JS0DdEyf6CKewKxvhHejTPQzuwz28COP+MEXHDyraqcNKC5AjbhAbS+nhUHXqFSGaHYiN
X-Gm-Gg: AZFdTZdPxCtZdKUXdIU4uDu4ZPml8VJtJf9UQ8KsEumyIGGaUCkjV39XkwCB9osDHhH
	ge57eOA/bTKBXL/RvtrTh8xKNKi/QqLKAfyIANYpwF+GIwwi7WqBoppIlyZWvMhxYVXwwKHoRIi
	pg+iuohdhwgl9bKHojTxQaAybHsMCRKBRQqfZyv6tIS76cwagbegbuarnj1uModSTtdHU0gmCmL
	iEeNpBADdcL3Z0iZBLoORItqQGd1d1RFHUn1u+arBb+n99jh+pvDCH4lHmIzNhuwMjynVBRn0uh
	G1dzzUCP4Nf46+0JdfsuY25Gv0M0ou/zsI1v6om+ZsJim0ny7jHv/2ijNVO0X4XR8/Zf07pkrOp
	/mevwT23s7FONds+1Kfbo9/rUaNs67BEBzoyixzR7BVwSqgAM6clKc6r9DzVfzbTtzcLTt5mVpC
	fPWbN2H8wqEKqA
X-Received: by 2002:a17:90b:4ad0:b0:3b9:6402:1e5e with SMTP id 98e67ed59e1d1-3bbbb7dc6b1mr12848047a91.4.1798116566816;
        Thu, 24 Dec 2026 04:49:26 -0800 (PST)
X-Received: by 2002:a17:90b:4ad0:b0:3b9:6402:1e5e with SMTP id 98e67ed59e1d1-3bbbb7dc6b1mr12848007a91.4.1798116566304;
        Thu, 24 Dec 2026 04:49:26 -0800 (PST)
Received: from sdciot-sh07-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm23309194a91.1.2026.12.24.04.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 04:49:25 -0800 (PST)
From: Linghui Wu <linghui.wu@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, kernel@oss.qualcomm.com,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
        Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
        Cheng Jiang <cheng.jiang@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>
Subject: Re: [PATCH v3] arm64: dts: qcom: shikra-iqs: add M.2 Wi-Fi and Bluetooth overlay
Date: Thu, 24 Dec 2026 20:49:12 +0800
Message-ID: <20261224124912.3504186-1-linghui.wu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <3v7ya2xot7tjklzw2docgzt3vq2d2lwqxnaiux3ehjqg424rne@ealrgump25o6>
References: <3v7ya2xot7tjklzw2docgzt3vq2d2lwqxnaiux3ehjqg424rne@ealrgump25o6>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: B2ev17XsXQsuDVoqQtQq297JL1c11E7C
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1MCBTYWx0ZWRfX8j6QvqYIUVEk
 7HAJRylyVlDbgv2fv0rrF7YerXz6bVKnlH7AgZMrNHnMO4Pe1vK3HQh0pkEY3vw7sYTU8lBUj29
 2fJl+EbQTWtuDefJII6uTqVWP8q3sh4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1MCBTYWx0ZWRfX8Af2ubOT0hqC
 SfxXxGSgM3lf0MmMfu2pM7rFXK7piKtA8BkeJooWrhEaUEjEbly10v1HI1hnvMwd03rO2sWhYF3
 oclEdGLHgepqr+RzGOZc+Xrj5op64e+IZFUflUWRkcikjW5Ahl/y5y9Y8usPPJfJBWEvtqGP26f
 E3apunwBrxr23GZO26czuXb+FvytILs57Mg+S3pMz4MCb6j557mTnuX5uCPLxdFZV+9gJwt/S4W
 7IvQqzOLalWMQeVfp6Lunq/sNpdai/5IdLkmRCuU2JHreaNdM/AhTWdx5L/GktYa4q0tHUsH3Cz
 uQsAFX6eHz0YCMJ7DduvgwXSSNFtis2mR360h8NJFt1AXSJtmpE/HylTqyIzQiGMQc9C8H4BEZP
 xgt5kAVeCEert9rmZWpbVCrnUEBemeO55CUfQhNoArI5cCajpjkYIOr8dHa0YlIDWBPGQ1tbwRY
 23QFYHA8iMBC3x7oGeQ==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2d14d7 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=lEJJOZsyHmvDH_i9SH0A:9
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: B2ev17XsXQsuDVoqQtQq297JL1c11E7C
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240050

Hi Dmitry,

Sorry, I answered these on the GitHub PR but not on the list.

On 10/22/2026 7:20 AM, Dmitry Baryshkov wrote:
> On Tue, Oct 20, 2026 at 10:09:25AM +0800, Linghui Wu wrote:
>> The M.2 variant uses the external module connected through the Key-E
>> connector instead of the onboard WCN3988 devices. Disable the onboard
>> Wi-Fi and Bluetooth nodes when the overlay is selected so the device tree
>> matches the hardware variant and does not probe the unavailable onboard
>> connectivity path.
>
> You already got a question on GitHub and ignored it there. Why are you
> disaling onboard WiFi/BT? What makes it unavailable?

The onboard WCN3988 and the M.2 Key-E module are mutually exclusive
hardware configurations of the Shikra IQS EVK. Enabling the M.2 slot
requires a board rework that removes the onboard WCN3988 module,
reroutes the BT UART to the M.2 connector and reroutes PCIe0 from the
QPS615 switch to the M.2 slot. After the rework the WCN3988 is no
longer on the board, so the overlay disables the nodes describing it.

>> The Wi-Fi PCIe path was tested on a Shikra IQS EVK with a QCC2072
>> module. The overlay was applied, the link trained at Gen2 x1 and the
>> endpoint enumerated. Bluetooth UART and HCI runtime validation is
>> pending.
>
> Please don't send unvalidated patches.

Understood. Bluetooth UART and HCI have since been validated with the
QCC2072 module, and the commit message was updated from v4.

>> +dtb-$(CONFIG_ARCH_QCOM)	+= shikra-iqs-evk-m2-wifi-bt.dtbo
>
> How does the Makefile handle eother dtbos?

Since v4 the overlay is built as a composite DTB together with
shikra-iqs-evk.dtb, following the existing pattern, so the build
checks that it applies to the base DT.

>> +&{/wcn3988-pmu} {
>
> Add a label to the PMU and update it by label rather than by the path.

Done in v4.

>> +&uart8 {
>> +	bluetooth {
>> +		status = "disabled";
>> +	};
>
> How does the UART switch from the onboard WiFi/BT card to the M.2 slot?
> Is ther an automatic switch?

No, there is no automatic switch. The BT UART is routed through 0-ohm
resistor options, and the M.2 rework changes them so the UART goes to
the M.2 connector instead of the onboard module.

Regarding the TC9563 reg override that was also asked about on GitHub
(present in v1, v2 and v4): the inherited TC9563 node kept its PCI reg
and its "pci1179,0623" compatible. status = "disabled" prevents the
pwrctrl device from probing, but the PCI core still associated that
stale OF node with the QCC2072 endpoint enumerated at the same address,
so ath12k failed to bind with -ENODEV. Moving the disabled node to an
unused address avoided this. From v5 the series is based on linux-next,
which has no TC9563 node, so the override has been dropped.

Thanks,
Linghui
