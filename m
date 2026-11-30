Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027306;
	b=KkV4ln0MnElcHyw7y/su+jP/CNFt+rLd7MToAP9pRTM2pfXSHIQit+5esbRdZlkqQOsJ
	 vQJWwePCGzV5iKxOiNA+exLsHJp6XrtHsa2gT/3w8UuV+0d+x6VDenMt9s4kHUxRxaMye
	 lQB0QnnS1953P1WpT89F45Bz36oJP6A5ld10V72b/K5UM4oliqYalpwExTSb0SjoqEZ1i
	 Nov0Wuc0a1QwdqL3RFSgfXfE+omvfVNnM39dBAErxJBO0e+RiGs1MikB/hBAeBdRODLgx
	 NOuVvESXAue06fieFCpYN+MNnIFPNlPK0JxPPo7Egc3ilXyrjc7fiih9BfznmCNrbxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=75yOjGHgodUBLhGMgeNSA29YA3hXXhfM3HAFgXLmfW8=;
	b=cI6oGdLlOWngzjzqwhJ22s7JtyiLEcCNU9SGgkviFpOqQk4F3U5ZfW0aRLhhqNscYgq1
	 ESoHhWhskv04kBrCDE8M0Egz9o5QBnZxHkMfXIeUqQHE4odQqo0RYRCNKAvjjDy5H7sUq
	 BPhl7ojGlTQ69pu2Fra01fwzFZnDfjyRQpScUo96B+9Rh7OmvbJV0aj2kuv27nE7G2Uz8
	 AAiGiNJv+H/zbCEyXW2lK4McQ+wzy6s+Bb8qAlsILHsWN3/9zAOQljOb+48awNltOfIws
	 47q/8/zO2ENWQFY27SvfsEIdfmjLpDQKfg7U3srogqsxtV2nZMC4WmfjgdRCFcBUPAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hcOqCa/N";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cewBJm8T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3621B606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:28:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3621B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcOqCa/N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cewBJm8T
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GhaY787200
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:28:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	75yOjGHgodUBLhGMgeNSA29YA3hXXhfM3HAFgXLmfW8=; b=hcOqCa/Nn74pwjNX
	4uL/oo4eitCEurdESQOlg/56RMuWFFCTTAWnXnd8LQA10nKc49tx2HBSyrCg/c66
	uAJIPwsi2BgYENXvmIN5ZKt08x4JZHf5gZrDao+F/qcZBDh41mt1BMudhWtmBNj1
	PwqwPiF7ZyYDr5N8c8dmVD2nNcTzmieHCq/jzx+qrE+O0TH6/LXsb0XK2lME+OTE
	wo2zCquL6K79DkvOrmZi6/jOhJnMCYhgrOk+1QZS0cPkpmvQcjvc0FsMLzrDpT51
	RXO696lrokQI9KNdJMNz3FwqsTuef4vOzZjRwKapZHtwCFM15xi1KGkRJy6Ttywy
	KekxXQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89d7qp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:28:24 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55cbd8c22b1so16642581cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:28:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027303; x=1796632103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75yOjGHgodUBLhGMgeNSA29YA3hXXhfM3HAFgXLmfW8=;
        b=cewBJm8TgZqImK46EPm/ZQSjmqiZbCOP4VYu/66aUSbp2yaAmfAJQosWJ4V9N3gPV5
         cbSgxwNkxvo+X2N+8qBOO/e48BUkFnaYjW2irjdsepzWgneOjYbzDXHLoJfLKBVrl8WG
         M1UTyhekwx0g4sGdPQFji7TYnl45BRZbqc1Zu2iE3HnecnfLcdjaWsPGshjM+Y9xThnM
         okVD7/VMyusD0YTE6Y8UvT7xwkNI8SCp4VSPjuHKlr1fHji4ae6Qi9M20o+0hDN+XRTA
         prsPEE3qhGnf2q/ZjbbMhG/GfdaCG+ggtHgWSopAqlf0xWHx/ew4ghIMME/eEdUJczPg
         OYTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027303; x=1796632103;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=75yOjGHgodUBLhGMgeNSA29YA3hXXhfM3HAFgXLmfW8=;
        b=DZZm3/bqf+avx8c0MBjqh9fPVstxw6P5CxPrnJQnaUSdeA8cAhlHBZi1TZRsSvnkf2
         Xv28oSd4cw5O2leXg3rWWFuPZNhE7vyFaoZpl9WjX+BNuJ4B97S77v3O91K4HKECsLyB
         wL97afCEMQ3wdmuJPivW13+SqxISijQ4IOpyFLisn9HkXNMleUO2bhNH+O6Xq6EPuiSc
         xQvozftSNm8fjYIlmiMpQs9/+kHT+bo2bA2Ixp1uTaF+vWaZFxKe4NF7nRIrOdmbfaK8
         w+ClLSGbJ5SY6ZVtKgqmj8JiGb3gNG/hiryRYHQkfHNYd8ekQK0N6Rvg2cgWW89HIbnh
         Rmjw==
X-Gm-Message-State: APuU4Z/hVq9t/ydLKSLlOU6G2wOFIGrYHlEzDA8dhft5iZHCVi6JapRZ
	AXuZZ/MJbriZC+jh2JGevPReTshY1IvsHZIgnq2bliC9ddqhr9Olox80pgO7/mVIt1ZrJi2kVSE
	lsBEcOVcHz3K4ocNMzyCNwgcY8pgvsYT1pvOQttPWDm3FMcfpagYd1zGyWjif963sw9rU
X-Gm-Gg: AZFdTZcKdMkb9CX6H9PIoSq19thK20+VOav1w1GBVa82OVGw1shsSNhDL6Gxm5YQWwR
	O2RIwLwrSIVe9waKklLKn4TJpLATF9wUasY0W23Mil9tKnfs0ppyxCf9bTrcRuqYLTg9+lyIq+6
	trla4KP/xZ3wN8AUxxcIbH1v5AypcdgJtr7HyfDRVHaeaTg6JYYI+26Q9At/C63qWNPhZCW6Dx5
	KyKYKfFbhUtvaGeX/WUQo8WxjGyckJ+yv4yPYxvvx4OyDR0PDPOQBblOKH+cb2rBeI1GCLyYPIX
	QxEaWT9sDpWbYvYJhft9n7Rh6xKTfI3gvX5yE1Az5aUR/0Kt9safwaQ6fK+UreRbE+3mtX/Enei
	/FXSd4IvJClHbZERinjnsK+KHvovMzwJs2zvujGjoOwz8tR8XjoteHtj2RStdr/Wnk9dHiyQ=
X-Received: by 2002:a05:622a:e447:20b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55d76884627mr587035871cf.1.1796027303511;
        Mon, 30 Nov 2026 00:28:23 -0800 (PST)
X-Received: by 2002:a05:622a:e447:20b0:55c:b745:bcc5 with SMTP id d75a77b69052e-55d76884627mr587035661cf.1.1796027303099;
        Mon, 30 Nov 2026 00:28:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae67bd3sm1127423166b.27.2026.11.30.00.28.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:28:22 -0800 (PST)
Message-ID: <8c6f452f-f6db-4649-a48d-1e4b563e07dc@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:28:20 +0100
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
Subject: Re: [PATCH] pinctrl: qcom: Release the PS_HOLD power-off handler on
 teardown
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>, andersson@kernel.org,
        brgl@kernel.org, linusw@kernel.org, sboyd@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        liguangshuo@mail.sdu.edu.cn
References: <20261128110235.875432-1-202300460064@mail.sdu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128110235.875432-1-202300460064@mail.sdu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: q8vJJh7GGzDR3VGyaKBBjqfz-HeinbTn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfXw+KqZC3q5SeU
 rNf5yZsQSX47QrgBmDlo6R084ive9LmuoRJutCh7UHQFxasR27704A2IjE58Xjj91tbYYLbbPxw
 2ZV76RsulE3HaVj4J7F0lzDwpoFzaog=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d33a8 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=a6c_KIL8w-azfEOqGNgA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfXxPZ4Y3OH/uiy
 IlbN2S4Fvq4Lw4x6LU5AaAQoQ1pc52hY5SSpQKuo/l8u4N7dlK7m4EOFsWI1BViZbvzyJH2FkUP
 pMX2mOV64BKuWTvyOqv5HEW1wXLiRqDhyEVvHum+aP7quaeIIuRR2WIXiJpFlPhIkfOVPNg0XSc
 LH/bUJsIPYhBXWPSe56JIBJBOnIE41SFS9C/PR7oiQe94g8mlOjwuwtGcJoDdwdTy6qfg76V0ds
 k3BUxf7vL6F0oMlaoNy3/ASuTB7aHnmABXpty0FBru615rZ0o0PkmZTnWTBgNhq7eZCEW/aSj79
 MJcSc80PpRLZfltw6mdUBnX6dKj04otesEPsVTUZqWcWj+ZIHtyU1HthbrjsrLoChW4cdkm/E2c
 hm8E4QvT3AGOLl749+OP96ZRDmbVPa3kOtRKed4W7pCXQ9jLTqYLZYrLxxacGKfIyk0yq+bmK+Q
 AhydIgF38Nxq3AmE4CA==
X-Proofpoint-GUID: q8vJJh7GGzDR3VGyaKBBjqfz-HeinbTn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300033

On 11/28/26 12:02 PM, Tian Xuechen wrote:
> From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> 
> The power-off callback keeps a global pointer to the TLMM instance
> after its device is removed. Register it with devres and pass the
> instance as the callback argument, as the restart handler already does.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: ad64498762dd ("pinctrl: qcom: Hook pm_power_down for shutdown support")
> Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
> ---

Please rebase this on linux-next/master

Konrad
