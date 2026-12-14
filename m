Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245450;
	b=tdIIhyCj84XspASZGrJ3xFtfLiit7lse/XQjkyrFzmwKdLnJ5eKUZSo1jzxRqxuTRCE2
	 2w4bayS67ME21c3CksD5rHj3BoyvjzVTdU6azfgwNQnoV/cfgh4MPyLzl/qX+itbCKepU
	 mVHtMi82QZeyusweBsIg5dUiRo9xQ8t+VRirIswwBZuvw9g2JK22GhVWV1RGj7sVu8QX6
	 0Q/ruflc5GADDlQ5FEnQFcXCs6NFEegqVK+69bFiM8b0BLgCipBY+5grc1Z2k5ibwu9/b
	 VILXPVz7GERnCwPm7Lh7Z2xTnyWYNQV7VTQMOU7fcNAitnSyYFNp0KoxXathS3yN+jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245450;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Viy+p+SugPa+AGSwRZLV7RMDazndsBAqg8eUmmr7a2U=;
	b=0Q4DlbqHNItmIplEm4ZQfj+hQrhJI3BKjNg13CRNe6nIbJiB5xGwVlZms4cT1WvKd9zA
	 OFB1D2w+UV/09eQ7DjWD6LOnhunrDZZIlLBC7hkJS2pdDlSjoTYSX20mVLAdNfAkEOm5z
	 rmdhLuujREKh7PcdUq1kmLw95vDkt0r1tQUr5fOzUgdpAi57mSMS+x/qeMSS7VFcb4dwy
	 H72okaNjZhUuyxhragLUtzHj+p7pwWv3xXZVlDW4+Aogm1xy/XBWDyk/qoOEAdD+XgBee
	 AObWUYVN+IuvRqa4c72esl3a1ifpC1vnf12TIQGXmpIGGnOESHr7ZdXJCBQB+b4pZAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VXKp5ziA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHFn1aBJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFEB6606A33B
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFEB6606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VXKp5ziA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NHFn1aBJ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh5Gm554460
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:50:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Viy+p+SugPa+AGSwRZLV7RMDazndsBAqg8eUmmr7a2U=; b=VXKp5ziADVQBhT0A
	53Hb2kipAy9jboa/fQFN66zeZuwcsDxr4X6lSHz5P5Tof0Qqg0222GDYinAaJvEe
	EcrrqJshAmjB/SwR1dxddcQknhAihgUzVMCK8P2ocRSWexZIdofDZdT4HRjalpe0
	6ttdKqhJxOfYrAmnPOxSXsCRp1IzJ/M6dR8IAODOSWH0j88elJu0F6nJdQiN7M6t
	qD3RlMER4SkltpxwgXIn3BXRCcztYaTrbJ1GZWdnnVjRiriSXsJ08LlKzosO93Gp
	ZPVsHBYMW8eGCduNZ9XeGQVkcdcUDBnJaYsSjGutm70KTFUyP/K3K/8pI+uZum62
	AWJ3Nw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vshtqj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:50:48 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso5069591cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245448; x=1797850248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Viy+p+SugPa+AGSwRZLV7RMDazndsBAqg8eUmmr7a2U=;
        b=NHFn1aBJYoTTkF81Iwn6+V8zYY7SonZuu19RddsQB7y/cI7dhZZvAn/pU90NAs3HkD
         4q33xUfe/ripRnYU+FnvjfjW1k9JoFc9u6jZGlBZhDPIvrFesg5Y2KsmN/3KWZHXaTPz
         d2t7hALEwjVNAZMhQJomiqD+dBliTAOQaVAecV56nlQ6fkNesYY2mUVy4AIe9b9y+v74
         p25hU+lEtNhxII5tPOhA+3hIy5FB4IQj6l6mrc2zQKT1O95/Gp4a0lrdIvbV2AFTws4q
         LRVMgGM1LfYPdguNnJqZGoPZGLz3mrcCcHibswi2aCBcfCT5pzFRXgXWMeOuQxDmvarz
         h+lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245448; x=1797850248;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Viy+p+SugPa+AGSwRZLV7RMDazndsBAqg8eUmmr7a2U=;
        b=upyC9zKDHOv+z2CgUNBEZSwMecNmfa0lu6ZMPEdqGiYM93FAjPqjPK8PU4BnG80TSH
         I4mVa6im+LYLBpRRf3MR5vOkbSuhLC7/DG5M3IFmStd6mNt42rF1UlmqUQNCpdYlFx83
         BXMeKBGoYFWMrPXKNDR23DB0YawhADBhVQQr/+SrjMxxrgZ49PS8faIJdKQ2wxGbcKNd
         HL8eKo4yAjPAeMW4WQbB4FaEKRUMvJMuYjUiOyTMIcG0ba0gQZW9mZLD0xwhsmI5HgDD
         7snGcMx7jwC3Dl2q8miKshx01tt66iSyShQGafS5l4gCUrkeUQviwMNePc6Ndw1iVrPx
         eKxg==
X-Forwarded-Encrypted: i=1; AL+hErGXbKHq/HWxbCV/5adtUIsrGEDghtd3JAhlJx3Dey3r4+8GihAJJBlBSy4mrsN5tojgh+wry//pfyXuGcvS@vger.kernel.org
X-Gm-Message-State: APuU4Z9EE9OpOvwOT4IakoXIIE1xfN8hRARePc3whgX7aPF/rOG2fIo4
	AS0dLILTXN2K/ZetjTSu9yoTr0d6Lz5RFkudJ7oLaIdpZpyYd1vN3bzwJ2ccOsWU+W2dBMyDWev
	oyOIkCGk1RLafd6BvQQqZyAyvJ2v75qgMLdjoWqcGoTFygEcRFeL+KrFp47o1e9qtFQUI
X-Gm-Gg: AZFdTZe0+WGNQFxogD2YyuYVqqY1pvZuDpLKLVRzMWbrYTK23PQe8EeYP8v6kHu0/sP
	DejFGp0N7IdBDlZ3Ldvr3U3pIsX0cmgVxdILNOzlam29gkKbpwyJkbafgcHfoq9GnYN6R7DGPtk
	eJkH8n903Lx/l7/elNy0fNeN2lM6J3Sv3R4rDPGZTwmQJfoJr1HvFXjuCW/BfsgILF2DsFYLFeR
	r32Qnrbxw6spMmTVAc8hitT39+4P1/lZfoR633hr1ly9c1xPnDfbcGk/15FDnlyF9QLt4TsyAOP
	LY5OdbmXSJnMmVWT5z4B96Z6N4bCbMWxmM93T6lyxIKURzo4OzD46g8OOw3BNEUZxYAHSU3c7/6
	GRUlJn5jK7EE9xpGTrQtSlnximb1TUNJ2AbwWXCXCw/tI/qkftCPOM9caNXC++egluZ+6h0Y=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr168843181cf.4.1797245447884;
        Mon, 14 Dec 2026 02:50:47 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr168842781cf.4.1797245447272;
        Mon, 14 Dec 2026 02:50:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56016814absm161793366b.7.2026.12.14.02.50.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 02:50:46 -0800 (PST)
Message-ID: <f4ef29eb-bce4-4d03-b3b1-b0a93a9b41eb@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 11:50:44 +0100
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
Subject: Re: [PATCH v2] i2c: qup: Release DMA channels if interconnect lookup
 fails
To: Yige Jiang <yigejiang86@gmail.com>, linux-i2c@vger.kernel.org
Cc: Andi Shyti <andi.shyti@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Stephan Gerhold <stephan@gerhold.net>
References: <rc-review-20261106-v2-vc48-group-8e29ee9ee1f6@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <rc-review-20261106-v2-vc48-group-8e29ee9ee1f6@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX2zEad8lNz7Mm
 ROFddl3MOh56kdwRwTdRog7QmTERBjDL8GXGAlSDAO5Iz+dF9X1MNM5sGiAkVKjOp7EUBbT2BR/
 TzDo0BTaX7QqgMyFRN0v8pcyKWFwlWg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX4697XZ1mFYCC
 zZZr9rrHKQKpzlr9eEtC91KwGlfxucqt5UFx57o4iMdP+oFsCItdPKJzR/zef6vBviFtOIabCNv
 T5zwUq9Ld0n44TvgFU6ZLkPuOEoQU5aygRCJ0YP0bidj48SQoWpbGgXX/Dc+05mP2hZ+a9MewaX
 MYfqSg8pfV9z5S90XjusbmPKTLQKiCvn7RMKmlrY1aEXMPz3lmmnbZMtpL9LNFES7ExYr8HUTEA
 ecCpcWu7ApIZq7njtd11tKkynDgiOL9wRMBgE+Qc9GhB/BUsnvjZ4bCSwRmFma3AA27na1RfttJ
 OZKfZzOal9uttLud8cXU9qPV675X9MosM6Aa0UQG+Ob5d1Wh0DQkGtAJl/WCvlfNMuax+OltTAQ
 Polabn0B5oI/L6zwd3S/N1A5R1NFkjqfex91DnKGedDIyoLr07ZjFCEsLatXVrY9nKOqfFvnSU/
 S+VX7nZP8nlwFyhlk+Q==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fca08 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=5nepoHteBdITfgiwhNsA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: ff7B9zMA5DWABDDTrQd4SHtkcxIF3xsQ
X-Proofpoint-GUID: ff7B9zMA5DWABDDTrQd4SHtkcxIF3xsQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140043

On 11/6/26 8:03 AM, Yige Jiang wrote:
> qup_i2c_probe() acquires both BAM DMA channels before getting its
> interconnect path. If devm_of_icc_get() fails, the direct return skips
> the DMA cleanup and leaks both channels, including when probe is
> deferred. A later probe can no longer acquire those channels.
> 
> Use devm_dma_request_chan() so probe failure automatically releases the
> channels. Group the two requests so a failed RX request also releases
> TX immediately before probe falls back to PIO. Keep reusing the acquired
> pair when the transfer path calls qup_i2c_req_dma() again.
> 
> Close the successful group so it can be released explicitly at the
> existing probe unwind and remove sites without releasing later device
> resources. Release the group directly in remove, preserving the channel
> pointer state there. The direct interconnect error return is covered by
> the automatic devres cleanup.
> 
> Fixes: d4f35233a634 ("i2c: qup: Vote for interconnect bandwidth to DRAM")
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---

I think this looks good now, can someone else take a look?

Konrad
