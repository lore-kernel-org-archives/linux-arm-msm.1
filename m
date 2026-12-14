Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241833;
	b=AjHz6Tl2VN+XFNKUwo6Udj6Kd3i42DOpBvpWKgMHMJedWa3WaSCR5MwsnZLU38Q363+k
	 W9xmssEwaBMRKINY282hQf0vKTDEqA+FGsPNsgwqPesfqKqr9IrmfzLAxv+I9EtWhRlS5
	 lAxhz6so/Jks+TPaq61qL9/8zwdFUj4BS1+1/BvReNVBwAA2XPfER6Js7XosbOLOi3K2m
	 OEj9t8TjH5OARt1aYkbRCGB2isybJBV+LB4b+bKbB/eioHRqsPTEYvWZXg56V8sjvsAHT
	 Hdosw0YevxW+8W0PFRVWmnZDky55/oB8oBn2lx87W3BGsLxOUkG30YPTA5EOt0I5cXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=q3DE0bH0oVc78CTlQ5sTBXudFWifaD3dhYMuwyVqFpM=;
	b=c0XuIjYKoyUAA5DmfuByZMR3ftDZm7ru6FMLcUKFDqKeHcBJDWoNMiuYOF2KJsiMkcRt
	 4o+QwIqrps7nKdSTDQlB94SkyAQGo08YcO86Exo5QhuCEsznHb7AoupLMk0MmXbUeAyOC
	 oAyfgKS2qrwxglpZR1QaLOx31YW0/8/abp1VOgHeYAdfD1rlcdYAsF2MtG+sxVw2c/A9m
	 muogOn7PUkZq577jE/GCRjJfHRs0ANxcldilXrKek6IyWbyGiK4pkC/jbM4i9oPk7rExt
	 JipeA2Vs0rrnmF9EIUzmDusyHQ6ld5FZv/pSq5V/T+5qJbPVcUA80Dk6Kt0Aka/6GjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YymV3Zwt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0KBzgL0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D1AF606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D1AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YymV3Zwt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h0KBzgL0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8oKaQ3892679
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:50:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q3DE0bH0oVc78CTlQ5sTBXudFWifaD3dhYMuwyVqFpM=; b=YymV3ZwtiW3RvETw
	n+sfjAoPrzgc3pdfp6fmVICZBi+IR9cI8rLS/UcDe0Ftl+zJSiVIERDgZgfHm2TB
	ChH1nKJlk+wltRNtRB6jk867zWdpNJO6ZOG0fBG6ENJ7U/kPCnl2QsnYValz9NGi
	NUSaQjXqL/I07B5oRw6UJyV4zeTBRG2qBW/5LRGDgxeXHYrQJHrGMX47rQfmSGwU
	5Du5F23sxqrvRTebRq+xl3TAeDRL7Hh6+XPPkzT9E8u2+v6Ib5vMD0RbpEHTxbCt
	NW3SpEu9SALzjO0vmXYzOihluqWGWfqIYJ9Dw2NqROuNdunfemG2zHhs5E/jQ37l
	GO0xpw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2g87t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 09:50:32 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dc507006bso11012821cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 01:50:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797241831; x=1797846631; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q3DE0bH0oVc78CTlQ5sTBXudFWifaD3dhYMuwyVqFpM=;
        b=h0KBzgL0kDJgwkuXHq2cL8y4+y/UAp/U4f3VmrNm7mNOUAPNP5JE/ywXI9WsyLxYHA
         lrwpxFMG0YnW1DlPzLyc1c5nNSljMEKCCXpRDcWZrhOo0PwOYAs10zfI2/db4etD12Cp
         XR4R7sNhS5NS7NyNe/Mfii1Fg6wEaTTU5ODtdBf4+Qg6S6QFFL+c6fZ1j1tB/yAK34gE
         jG5mqWL/Qu92btzKdYOCkmEvDpZm/+hRPhOesJZzX3GNmxegTJRWqtrGvMs7bRRdhnzG
         nHOZ1j5Zr2radC6nHTylAsEepL/8PJ4dlyv6QB/ZDOECTQLREBmFEhDlSwFoiRQuVZtL
         /cug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797241831; x=1797846631;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q3DE0bH0oVc78CTlQ5sTBXudFWifaD3dhYMuwyVqFpM=;
        b=FxJXL/6+7AtzEMsU7B6VA4g09l+7AuPe1rZ8e6jFLs7FgU/QPnL/23w5Cw0h4X8iQh
         fwstPiTA88X2bPQMxVX+tdODHoziaknjEDr/YPZWOmUB9hkKB1LMdI4/DIe/JaomJ/a9
         +PcpG0MpnUwX13aXIHB5S8qg2RDE07gVg81Pw+hvVomQm8w1TSgNMUGqrNuU0vFS6JRJ
         G1EgDv0D3xirNMQgCDLyY6fg+VggZZ8GWidBFyYZl4XWzUJwoTulroA9w0xsAsOUOydl
         cOXIjWoF43TEOXvxgysqw3ZFHGiKMp+yTcbeY0HGVp9xo50ezkrapJpJg02PD1+Zk+DL
         VyeQ==
X-Gm-Message-State: APuU4Z+rO9+h9lOVNIS9Hcw9ETcHjD83kTRn54LCkY0akzw7j+gLmejg
	utHEi96J3jlxQ4ROnhV89qCF1KNhGmtdl71XafJRJFp62wv39lT752LkdF5g9hKhIbw/LyUTgfH
	9vqEFapIJhyOZA9KB/0cQkR7cba8FwLormp6CWrXhFh/CHQjZgTiZ92jN+E7JRT4L8YZz
X-Gm-Gg: AZFdTZeMWxiiCJJhU6yo3BYgB/iAOjyugwTviGtoLZ0PEBNGVNqo/rtSk9KFJaPT5mL
	fUSzzd7+pxlwBFnt6n5LGXNOSz0ZUeAj5SgeOK9r+KPlDQVQX2oAI1oJq27ihGuP+unicTuqbXn
	l4HAA4yt237ba5lJ1SE0f/1LtpvSQuwcGDCmHa1swmUl444LYigsaupJzN826LpcRjL7ITRoFxp
	Dl/mmVp3Iw51inn79KJPEPAE+9uE18GdKJiEXFzL1IV9edU5EesSUCmMnrzMmIknZpILLkdI6Ri
	P99eA40QH+niwOEWHcMqZ/MpbU/cW/NLU3rre1c2IcxMD1W+8EvpAAWAeEk1KEctRjUsgedXD5s
	2Qk9eO7t0ziM+pQqV2VixyGQNyWFQzjXNMBi/ROVKDeUIJmO/nsgfFv6uQKYmrSnFMfnAwmE=
X-Received: by 2002:a05:622a:e14a:20b0:55c:395c:610 with SMTP id d75a77b69052e-55ea6b931d9mr123512441cf.4.1797241831604;
        Mon, 14 Dec 2026 01:50:31 -0800 (PST)
X-Received: by 2002:a05:622a:e14a:20b0:55c:395c:610 with SMTP id d75a77b69052e-55ea6b931d9mr123512051cf.4.1797241831160;
        Mon, 14 Dec 2026 01:50:31 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a44f3sm155103266b.45.2026.12.14.01.50.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:50:30 -0800 (PST)
Message-ID: <428ae413-0021-4d95-8000-786b1bf63e90@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:50:27 +0100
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
Subject: Re: [PATCH 2/2] pinctrl: qcom: Warn if requesting an IRQ remuxes the
 pin
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski
 <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org
References: <20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com>
 <20261213-rb2-bt-fix-v1-2-2921cff85262@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-rb2-bt-fix-v1-2-2921cff85262@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fbbe8 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=VL22DS-8x3szLwj7B3oA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: XgdAHk9ueJWdRGr472fE4QOCsXKUY1F8
X-Proofpoint-GUID: XgdAHk9ueJWdRGr472fE4QOCsXKUY1F8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX4oZSCrLHUYI8
 zuayKG1PphChChSCIy/as5JVCPj0FFaDDug0kcl8ZauIGLzYYtL7twUKaQgbr6KUbb2pRxRAnHK
 d0xE3dIixNmzts6Hl0QPatc3FkKvHXFJKTd/PHdPuYYQBNHwtWWCGOSC7gY7taSgsZTht/bwtV7
 MT9n7mRIptgXsPEHQBAgdUBD0xiYFxYwFr9ZoLfhWkbOEx5uUzypIxePxIvFNVCcKavs5m2vhT/
 YO/a62HDfH6+w+iQyFNslAJHd1l1ObSVxejRr/b7fj+60Mr0BkJdpB+qbkW4UzPXiQmr0N4SXwm
 LwNpIqgNRwwMu9odrj0qDTKE3vgsPSa8UYTqOu2B3IE97ORaj0/13kvqRQsfJ6XUOPsMyxgVxAf
 p6N4i2qTFpTMIUwF49bRgCWadRjzuIjV+HtmxZohtr4TdVJK9qWXCNMT6rRQSOpAF60cH+9c9+3
 H/zNF5snBWUvcwa6PUQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzOSBTYWx0ZWRfX9NsmdWZCOEjA
 1Pf4iDz1FruQgg6He2a73mH+Qk7/RTYedUJGI83G8sJf+8Qh3yAQXgAmAcKK+fCeYuu1c4csBzb
 PORaqNnfKom2kEQIGvOJ8FeO6x6sv0U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140039

On 12/13/26 2:51 AM, Dmitry Baryshkov wrote:
> Requesting a GPIO IRQ muxes the pin to GPIO, even if pinctrl has assigned
> it to another function. The pinctrl core isn't aware of that, so the owner
> of the pin silently loses it and can't get it back by selecting the same
> state again. This broke Bluetooth on the Qualcomm RB2 platform twice, as
> the wakeup IRQ was stealing the UART RX pin.
> 
> Warn if this happens, so that the remaining users get fixed. Once that is
> done, such requests can be rejected.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko is unhappy with this one

Konrad
