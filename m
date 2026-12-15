Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342709;
	b=46LWPNkH09rvdSjPSQq5yqVQ+wp1Q4PGDjZfINJEAICJHKsYkU4NqjaRCJXia0854QOI
	 RVuAer4ASny2h629XeuBsSV1CR8WYFvI45D7HTQmRz+OCGSqLtB6DsUhgibWAU3WSVqQT
	 2gXpD6/GGRojsKsqEjoBsWbuY0XKWE2JrIN6JJclC+NjVfc4ynNjPbOSsG/7ruX6FNyfe
	 dasXrW06AcNoBjRK2lFimsdAMVxw+61gp0hFgRcxturSA5cxylOgxcdinD5HNI9pENRqP
	 PSKpjY7/Flxg7/IZUgx+FoKsi9cL78RaVFntgNcYEjVecK75CfiSYIOc4dMo/RVXIfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342709;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PBtMq4iJ9XewBTk3XMyQGKh2YcsJ9SfEuQ3hbhhh4YY=;
	b=bbUAp7u7aVXE1dtxdH/si7+bMu5YEN2PY9s1NxDDJk2ZGo+NqcUTxDyPKwPyP8BdbqC0
	 kLwJ0Q+q2A13Vn+/N1Prw60wDVubFNtVzlwc8mS9mcqcEeYpCLWR9q/8QTXfH0VwHg0cJ
	 erH+SQ1PqLw8PdMKTpJXwwUs5OPWR2A/ijS5eKnYBvwL3fnpXr4x3WTDIuxBj0ld/Tul2
	 QDvqnf56WZdlfd7QMVvhFWBRHzya6D/LOV4l2U/cHK+lAZrYtwgp8k/cIb7wcu8FldxVa
	 rprprNnEEvYxWlCBKlCKUVhzHc/biA+cartMBoa0VrqP+r/BCkOyvoIxC0RMLQqG9Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LKv4QCsF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YuJ0odWB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D793C606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D793C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LKv4QCsF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YuJ0odWB
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ch21263619
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:51:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PBtMq4iJ9XewBTk3XMyQGKh2YcsJ9SfEuQ3hbhhh4YY=; b=LKv4QCsF1A+HkX3p
	nimTGq7FyOf3EWzwhqmfc+hoLyuq1l4fUJsMmwiIyPontWOLnVTKzRoUN9QM3sGA
	HHnanhK7d0b0PaqxmFDRfIgij57TrCslfZeZeUwbAS0AEMqb3OrRQn5/50d93VYU
	2tnI/4CO4AzngCjEpnA5mhBNVm1yuwdbqXxvaL7Lipfh42DTD+T3wNBBDD49DaTe
	Alo/4TV6nh1s1exoV6wjJ9vOUlymP44bxAwBY7UdkcR26Acb6nOY/zdQEHKyOtYU
	R2BY67NZpqZ9kScQ01fDarVNCSdb5dTchzYdqWXb31g2PiZVG7ehw1ht+DWOlC5t
	Pb0NNg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf33tg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:51:47 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1a4053a0eso16307e0c.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797342707; x=1797947507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PBtMq4iJ9XewBTk3XMyQGKh2YcsJ9SfEuQ3hbhhh4YY=;
        b=YuJ0odWB2Og59S6JwQjvqpFp+kX2B8eYs9yrTZ5WnZDmydVfUmJYGBIvaVHgNBCAUY
         0yCabKLTb0/MfVPkmC7zBpvJqx41dKJBHFp5CQ89xl1CC2K43z6i8PgK5x8iXxLoqeF0
         shSOsrePCXjWDXIrDq938AXOGq+QXUzxqlPyMZUMRoi7l6Bz32jYZSp8HtpeEtobVy3n
         1q1W/rKNYAJfx+/aUs8X2pS19YYVBXqZe4RXDQ9cxbH/xPWxxcSzBFRRjia76gcjkKPX
         5MzxAJQKsO7RYp3xWkM6hqqFqug7NMxk9SfSWj7I6SS3ITkodeG0uPBCgnQF8gYBIPYZ
         XCaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342707; x=1797947507;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PBtMq4iJ9XewBTk3XMyQGKh2YcsJ9SfEuQ3hbhhh4YY=;
        b=XFTmzapgwWc2prq+9HesetuVHxh4fWGiEFZuy5fdiUKqrVL5DSwq862PhKvwG9sLaf
         kzaS7t1/gvDMpUP0FQo9gkgvAbKZv9NKrBIKT4pDDlAQu6qvJt1RUSXcz5yIWCqqis0f
         c2bKLYUfxIokKWNZLZ/hKTJJCF3i/snk27tF9xRBs2MoGCNLRo1mFDebH91L72mzNQtj
         NrrOx0Qb190TEhvS6bsdpGLEvZ70uKVnYwW5ReEg+qTkySOiv7v6Z7FSr5/UC/Ms+HFl
         0VAflFBNV65QVrjOvb1MS/WYaNsWp7RDACRdW1gtt0EvZ14nMvm0AvLAwOa1JD94Dl2f
         s7fg==
X-Forwarded-Encrypted: i=1; AL+hErEEXYPxEDOzEd8XrUPZ7Ie4XyW/PA0ObjLbhiAe7PaCvMCiALzMvtg+I/7NIoMya50vU3K7wpO7LMd7Pl/8@vger.kernel.org
X-Gm-Message-State: AB4q+uFxQ0MO3Ll+W4MRDjw8HvJ+oNn+lG4PMv5FPLU/tQo2GAUP8K6k
	7ADbWyIgUiXuawNt6/TK5Wf2LSsgUMk7eJ8mLzJVPdkQiTaD/4b9hlzOevn//ppW/75tw6Cc/77
	+W9eP0dxmOW8M0CMcVN0kEbDJ+w5cJMtwgmZLlkmfFfPXMAbY6k8P706GlzaIgpHzVb5CQJ0moi
	QL
X-Gm-Gg: AZFdTZfc+QfipSXx9ZxWFPh/no7+QSoQPLw/M2LN+McUjWP3RGcJcRQSpWA8bfjNX4K
	ANAl22de0ikF5iYmsHFIibQiPMgCKST6W76Jx7OIL0o0R4RTu/H0VvgT1tfCi3H5fzZ49CPIYPM
	ocb9wRJAPXoU/3H56LmGSyQk08iHJqArM36rywNFznuKl9uektlJbpDecNsLj+ae/KjYncyV0nf
	1/LcuKAKX1e5L+pdxM9iwOCZyT8CkKmneituHB3Br0JKJRCvSL3I9SUkbldyJSkAV3CKG0p3s8O
	0Z4/KgV929UsRkCajTUtNbrwHu5fsGAUifDGecaDnqt0pP2MQX+AlcKliYsS4+fbePV/Hhk/lTu
	DIGFwnF9qkvrxYAQmRkY1s6YSOrJscyf909dqoT4g+9ixiZTNTK/n2dBlePv3PUprNR4oK48=
X-Received: by 2002:a05:6102:1906:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7dbbeecc072mr714656137.0.1797342706756;
        Tue, 15 Dec 2026 05:51:46 -0800 (PST)
X-Received: by 2002:a05:6102:1906:b0:7d8:b9aa:c850 with SMTP id ada2fe7eead31-7dbbeecc072mr714645137.0.1797342706271;
        Tue, 15 Dec 2026 05:51:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm718110a12.21.2026.12.15.05.51.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 05:51:45 -0800 (PST)
Message-ID: <b16bb026-036d-47f3-916d-7c2112f3ff00@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:51:43 +0100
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
Subject: Re: [PATCH v2 3/4] usb: typec: qcom-pmic-typec: pdphy: reset the PHY
 for each PD session
To: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, linux-usb@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <cover.1796989190.git.vladislav.poplavskiy2004@gmail.com>
 <bd6a7fd9755e6d0e9cd34bed8944151695f8f83e.1796989190.git.vladislav.poplavskiy2004@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <bd6a7fd9755e6d0e9cd34bed8944151695f8f83e.1796989190.git.vladislav.poplavskiy2004@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2145f3 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=O0Vpgy56SDt18NSZ-wYA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-GUID: ZVf18ATw9qP1iKafspzvFEZb_24IbQy7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX8eVRxHHlAnlW
 6aeL+ZH1wRiB5YZwU2hZ1KIlrMUBgFcjDlUU2ud2lhte3r5HkaDOe2nkDx+meT+WbWduUwQchoe
 unvw/Sx3JurHcbl7XS8XHr7pHtEYIzzV6rWzYuUIfeFunzzNvvUpAmkTK2/aLtVWb9FhNJgGIn5
 zfsHNjcteK+BA87FJAWv/Ti0uWIwVvKEYYIUjq1lfdnrA5bLlRQEuB6g5kqr3sMEg0htBsHolyi
 xOEbGZr0xM4R90HLJXD1A6vTuflvxoHGzYSIZjpIU9Tvg+GJgXhzPmVi5TR8WZ1SsrwdqkLalPH
 B12PZhen2xdzWj+99y5oHyo/6dsqSnfdMtEGk8eRxnykrauY9GmYdo6dMaTf70sv+J2ue6X3OTS
 zj9zTIjvtghBokijuTW5FCPFoeEnPaNdxzVPB5+1jXG27cmWiiPKCMQwq1w57qVRbBjcQjuQ5nm
 y+mk6BnsYcAeiAEh6Aw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX0nUMEUpf/hMG
 dfbiblVeYLn75UrFtnklZ5VSuCkF+gAL/C9qreltoxffg9MiZYmLRpm7mSZFb92Prk6i46ADk9J
 YZWyL+sVeJvs0k8mjFnIcMGjgpIuu6w=
X-Proofpoint-ORIG-GUID: ZVf18ATw9qP1iKafspzvFEZb_24IbQy7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150055

On 12/12/26 12:19 PM, Vladislav Poplavskiy wrote:
> The PD PHY is enabled once, in qcom_pmic_typec_pdphy_start(), and is
> never reset for a new PD session. After a Hard Reset that follows an
> unanswered Soft_Reset, the PHY on PM8150B receives nothing: no msg-rx and
> no msg-rx-discarded interrupt while the source re-sends
> Source_Capabilities, so the next Hard Reset fails as well and the port
> stays at 5V.
> 
> The downstream driver re-initialises the PHY at every attach
> (pd_phy_open() from usbpd_startup_common()). Do the same when TCPM turns
> RX on after it was off, which it does at attach and after a Hard Reset.
> TCPM also re-enables RX within a live session, for instance after
> accepting a Soft_Reset; track the RX state, so that does not reset the
> PHY. Keep the PHY interrupts disabled and the Hard Reset work flushed
> across the reset, and hand the RX buffer back before the interrupts are,
> as pd_phy_open() does.
> 
> With this the same sequence negotiates 9V after the first Hard Reset
> (Xiaomi Pad 6, Apple 30W adapter).
> 
> Fixes: a4422ff22142 ("usb: typec: qcom: Add Qualcomm PMIC Type-C driver")
> Signed-off-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
> ---

Sashiko has some concerns

Konrad
