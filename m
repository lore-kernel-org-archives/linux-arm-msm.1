Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890133;
	b=RJ/eoYHW5E1TQ18vhqVLDtQhkjkHqP5zkwlbrcypq7III4T6ggcPNg1aAtoQ8fQd3gV9
	 HArQ1mXtG7Gq9Xyl4L6uoytAVaiepgj6ULV8YEqOqMjgJ+NsZs0zUSv9vKprkXJAPPj+q
	 apwi97qZeG/Fkwcv4xpWxetqI4/tlocuKYB9+N3aXRlqLqjL7LWODCBItBcU7HZ2OkfR8
	 6X9a1b2NmqZbADtr6mZtWPGcL9/1kG5uGpDxbJLrzmLJ7xagFOoYREKJzgZsqerXJ+UhU
	 afZg+fwsyzSJwI0dJsICcIoPmUuA7OetMymvyqEWtiImbIOs1DKlD7ZQ82Xh0Q/dReA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rO81c2Oo8Wjhk6QYREXb+gKEYlxXryp8eVFXkns9v6A=;
	b=TWuhNSCmNcFXpZXXtTz+amFqETB0zCC0RtrYOxS793SFT8NYXkTKtLI9oa4GshadlmWR
	 agdmQfJdbwB4oSylrx5s0V3cO9nA3l0zwGqBSHRCNoNLRzHQDjDuc7QpkuhsAM5hP32qX
	 FWhCrOQ6xHE8LEyntfbQlwQ9qhJVP0T14SG3qOeSGjTLLwcoVqYvkKb65Xe6wM13iiNa+
	 rYTGjW6kIZlNXGIH+NlTbcNi8nnRAflGFfiSxlC4XkLK0YXdfT91vELlblnRh7Hmn/Saf
	 NXcHxRD6u6WdhhNJ1MExNvttD01h6o8VCxBjL9/5nnasjBiGQDmJrdTm3695Qtzdulw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZyJNDBQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CXiz0v8l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 457E5606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 21:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 457E5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZyJNDBQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CXiz0v8l
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLJcCrT3454948
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 21:55:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rO81c2Oo8Wjhk6QYREXb+gKEYlxXryp8eVFXkns9v6A=; b=VZyJNDBQSownPYco
	YdlVZqvd8TC5BwJ2VexKgWeXMlPnvpv8jORG7iMLPLEFmXPfa276C2f066QXSOll
	BI/cxkeBsQF/NkPXFaX+ILcW2rgFjE9WoEet+ZcmAIvviKmmf//nLiWIVSOT75Z0
	+5uK8HFB8SEWSnlGnfIATDifXGF+OUWrOqIIahbEnSvM+eC2uPaOFWKgCt0sim49
	qm+k8dREUjsq0w9lKHHBqU5s6Ndc/z1mLIwlUEJ+XN5aUvKI3oz5C4VJaEwiCAF9
	RotujHUcA/r42/1V5IYPYwMLkWOYIkOB44NOM9N6Vu6UWEUsjzu7b8hJaAT6c9PW
	wlhcSA==
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com [74.125.224.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqa0u8kdd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 21:55:32 +0000 (GMT)
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-682071f73a1so369844d50.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797890131; x=1798494931; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rO81c2Oo8Wjhk6QYREXb+gKEYlxXryp8eVFXkns9v6A=;
        b=CXiz0v8le+iTLJ6AHK2xRT/hmoS7fvWeW+QWIT8nXlN/AOziHfjP6Q//3el0/OCFn5
         DblVDGGBmHk+gcjBYVZqHaHnrbN/QnWc26MBxlFuG3lblvdP0QaSuhABrtp0dFy+Rsbx
         uJQrXczVVAyFEC1vKdmyeP/up4OpOg4PTfghYjBMGMxAEwMQwzF9jEvEMLQ9JhxApck7
         CjO3bgAa3bGT/wPPuiMHULnHMFWMGl+kzm6c6VmgaiYNLv7spq4H9WkGuqzquruNkDx6
         MQCPaSPMw27z3QeK+3TwrTs63+yi0bGHZc1urpaogcdMAJ/o+7ZM9aHvw0WudrdbDRYA
         wUgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890131; x=1798494931;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rO81c2Oo8Wjhk6QYREXb+gKEYlxXryp8eVFXkns9v6A=;
        b=wE3r9vX+TCz+VEh+FtJA3V05eGfO/5QkTkpazuh/SrW4hJIXxaTMYF/+IDL2I5V6KA
         dBcDJPRvBQCVYpue1O0FP3lBeM1zbg7Bne0MSIGpMT6BNEuT9DwPomyVyV32g4+1k7BE
         aWCQtiulPprwe2Qsu4MCE2tG0eGm5PqBV/pGXmRPk+WTEcQcYl5rREel7gBdrvx7ibM8
         F5iHbERwutq8DVgiJ7NzCgQUHcqXZQtGvCu+qOC24RttwRCoblLuLJ6NdvS3FyEteMbw
         XD3hwhi3Byx2PjY0A6F8+7UUf0LADm58YoHlCmpD61UOYtd0YgmAjcLzCRx+2YwGQU5i
         Ydhg==
X-Forwarded-Encrypted: i=1; AL+hErGFtOIDkxNBlsJHX702eXrgueieqVtnyR55bkzAn0i36yVPLV+tn7q9KLfO85cfiAQJ1pjsGAT4G1Do08aU@vger.kernel.org
X-Gm-Message-State: AB4q+uF1pIpGAITAFzhBMghN2lRiswGUBspCAWkTHsVW5pllr38x6cJl
	67tcS6oXpkVB4t8YiSRkR8NMnblRAa87/BsCTSrYCHEsmx9M7H+PkIzV1IbWgl7kyWu+RzesDjg
	LcMyboM2e8Qt+P+UdiD5zEpDGTYcV5Aa404+tM6XkzxhS99qPet3ZGcyxa+MrlGvYvJeC
X-Gm-Gg: AZFdTZelXlwfrnP5qQTkkxk1Ogu+mO4vEAxtnXODFjneD8AXM7dRk3i0lZ9p/TivapM
	BWSriDKx6Hh4Q5KiQWF0u4Yjq4UKinyetMruetzkHm9SNslUVf7cqw0YFFUa4ypME8PxBDlV+vl
	AOWXCCW3DJFSqMxKQkgxGjYnHWohnFCup9z9KwnovmlNFac3/g5+UWp6dDp7qisIA9syIxZ9Te7
	TwQKlhZjqHSRJ+wghe67Y0ExbbcY1/Z/JqMlXtZNiOPN9UVQ83NwvxU4yao4N70dYFiLTWdAFDd
	xx3klI0T3wXsu41MW/cpSMdE93blKGCnKhw5bar7I+EaNjf9AkdQQPaXOp3E0XaQl1ISV9m8bk5
	raJLN37YhOgNS5s26kpNZFQWB2l5Tvk/DFPuKhyAacwu/78y8XjB+SapW6yW+F9I7B0inUbeFG9
	t8pE2qktkMKH3f/ZEtHkiLZEgGlqUg2dB7RDLhkpWTczF+ft+Zs6unoyQ=
X-Received: by 2002:a05:690e:140b:b0:67d:bbf9:11d4 with SMTP id 956f58d0204a3-6820eb5de78mr29560d50.78.1797890131332;
        Mon, 21 Dec 2026 13:55:31 -0800 (PST)
X-Received: by 2002:a05:690e:140b:b0:67d:bbf9:11d4 with SMTP id 956f58d0204a3-6820eb5de78mr29554d50.78.1797890130865;
        Mon, 21 Dec 2026 13:55:30 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681e24219a8sm2792788d50.21.2026.12.21.13.55.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:55:30 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Tony Jose <tjose@qti.qualcomm.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
In-Reply-To: <12b050fe-5b7b-4910-9ccd-1dcfd99ccb5f@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
 <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
 <12b050fe-5b7b-4910-9ccd-1dcfd99ccb5f@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 21:55:29 -0000
Message-ID: <179789012905.70409.2633453802336073439@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-ORIG-GUID: 7MwInDfPfhxh2C_MDrItqjJpSZmeQWQ1
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b29a054 cx=c_pps
 a=VEzVgl358Dq0xwHDEbsOzA==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=6jbKIeu7AAAA:8 a=_zQL6v7Nr3NmgDZf9GUA:9 a=QEXdDO2ut3YA:10
 a=uujmmnXaIg8lM0-o0HFK:22 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA1NCBTYWx0ZWRfX/992K5vokapI
 8Ha3Z6X7dKbHNKNG+zGjBknjVKNNZeAqp7aRI+v76w1H/rNZj8LBE+gsBa0jXTAmM33dYTchEeF
 Tnjp35Ajei7rpFhU7WjHZs8AKzwFNFA=
X-Proofpoint-GUID: 7MwInDfPfhxh2C_MDrItqjJpSZmeQWQ1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA1NCBTYWx0ZWRfX2AMnxI59JzPb
 RDDjm0IzXyl7iBNhHuV1VX+wXhePlfZBg6CM3jnudERCvTgbT6gY62yWXTepYY/kRMkia0FkSEB
 cT78JbIrsIrhG2wUf2eZhCe8QCbWx7JTKIzQ0ftB218T1fnWrhVVEqqtQ9oVsdyjJGL/CbZjFOz
 uCjzDqLRGT2DNQdqdquVIwbasqNGc48TzVumzIj0hYVLTpq7xeV6eFWXfX/DAcXwu7tr5vdkFQV
 SHtcWUGRIAqnqdMmDSc68N5WKAW4Zof+FF76OsaSTpLlbMyfYBJKCHgjV52scuy3XkkwQUhoZAf
 eK/GHv0yGuZLCPquqMf0m/KmAoB8t7188Tb4ZK2xqa6pf+xv7/a4iea88GhWkImtVMMDY8KaC2a
 TNfz4ftKsdIgdu+TsbGqiWSpSscdcNN51pyDyfCx4LllWdMGCEfFO+NbtTNjc++Tq46zhu4BDv/
 7J3/fYDPLl/2nVU5dMw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210054

On Mon, Dec 21, 2026 at 05:25:46PM +0530, Nihal Kumar Gupta wrote:
> I will move the sensor node under &i2c9 and also keep CCI use as an
> overlay path, similar to Kaanapali.

Sounds good, thanks.

> We did not hit the strong-pull issue in our testing. Could you share how
> you reproduced it?

It's just a stock Hawi MTP with the sensor on i2c9 at 1 MHz. It probes
and reads the chip ID fine, then the long register writes at stream on
start failing and s5kjn5 gives up on the init table [1]. With the
pinctrl patch and bias-pull-up = <2200> the same setup streams [2].

Were you running i2c9 at 1 MHz too, or was that on the CCI rework?

> w.r.t. MCLK2, this will be handled as part of the QUP i2c9 patch.
> The issue is that CAM_BIST_MCLK_CC only votes MMCX/MX today, but it also
> needs the CAMCC/TITAN_TOP vote, similar to Maili.

Great, that's what worked here as well. I'm happy to test the next
version on the MTP.

Tyler

[1] https://lava.infra.foundries.io/scheduler/job/731485#L2043
[2] https://lava.infra.foundries.io/scheduler/job/731486#L2069
