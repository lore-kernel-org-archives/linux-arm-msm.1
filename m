Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901801;
	b=otGu2fGdqtqIMwaC47NP12h7hLWshNQY2jbLBWCltci+D7X2THjAc47AFuVaLH2cCNFo
	 t9fPTvGC/ovD3k7d3R8yW3uLkJUtpMy5ujy2avhumbD7BYAORrhamyq5NQWjSkRgliaVE
	 eKpZqad9oeDInq78L5g0oNf5NF1OtEXDqFayvKFPXxfxIbWmnm9iYjql0Ha/jBAoSrabu
	 p8QNiSviQKyc/DjTybWxboB/c45345DSj1EmSmUeTw7ivvsLBYJRQCttXk7NSDo4bO9Y7
	 sKQL6U7wwMCCPEQ/+sJ+FoBanidHNTmduEhHM0dzi/vmQKvndJV+TS7vPQGR2UTO8wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901801;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=CNTpaLX6qN2P6Uen0HJQ9NGfJPkcszTcye2OpBpxDw0=;
	b=LVCkVyZFrLsm47lcprFLK2RYtVwBwFPaPysoBSEFa0cOYsdaBIOb0CgrRxybQfZH6B0r
	 ZF/LofO2Fc8TR1O0/sr+fSHP0NyiLNknrOMJyu6FWcneYLWaQlgIFcbljHyqQWin6R23u
	 3hfKeweLyDnEQThsDJlpwU0152bfn37Kt4acFILiUSzjUqpQDIDK1mZXS5FFMs9Zk4CId
	 fbnAoCHq3qiiaNvce2m5ny+K3cXhMf9SMf6PzIlgsIeVCgFAmOq5+GD7GLgjoKRdkCmEz
	 0VJ+ILjerZ458ZRzeFNwUOcheJP+QjP0w6VPaIsAwL3I5933UyrYvnu093Io5poNhmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k711260g;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQTtB75R;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A2AF606A323
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A2AF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k711260g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AQTtB75R
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7SGbv3900706
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:23:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CNTpaLX6qN2P6Uen0HJQ9NGfJPkcszTcye2OpBpxDw0=; b=k711260gmdh5GXZB
	WnTTLxexvuTznf+KlHN2f+KPUBclU0eI8kSDoDu7HEFGn3Xdu9egcU3tDULRz4oS
	zsEI8sRgSY73VJDiN8nQxqaZ/RD9JoVk4bfD99qYUzAM8mhMZpYLHwz0tcxr2QZQ
	NWll1k1FYAhQMfGtbYOFA9U1nLJW2D0Gi29689k2bGIIRG9D4YQuNY8qmJRy/B0h
	O4VDNP0VQQCYT+BeJYmkruMIZ0WdvX3vjY4iQP0503Ar5O8jkTLIqe8J8K8ZPXkL
	ecsSsEuRBtUIhDIL2CQAPHeXvH4AMPGWBz8g3thkT20MqC7undelkGEUgtpZQhBm
	ADXIkQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqqjgv04-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 11:23:19 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so5444611cf.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 03:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796901799; x=1797506599; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CNTpaLX6qN2P6Uen0HJQ9NGfJPkcszTcye2OpBpxDw0=;
        b=AQTtB75RHbyQeW5pmotRDHd8hg6gASXdfA94jU3ANGvsb7TBhr5Yu8nSfP16bkwmwr
         fGoroJGzxglxhOm6E3+XuakeOHu1z1ermRPzEbdOiQLXiGVa3fdRfxWVct02Xy4b8Bzo
         gbxdaCfEi+LCggCe+wwbDkRMSckobBU2XfMtb48cM8ydb82cFdJ4IROQuTwsdX0nZuUG
         K8Ec9hrqJxc7x0r0TLJzI7vVGV6UWqlh9D/iqOgtxd5S9xP12PXehGBD1G0g9dFzxi2t
         TtX56Tl+socRzGwoMrhxb4afuYZg1DXMzRUtt8DqRevefPEh6620YWgY2PnqEkkpVZwq
         a7yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901799; x=1797506599;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CNTpaLX6qN2P6Uen0HJQ9NGfJPkcszTcye2OpBpxDw0=;
        b=a+tGy9B7OLpBhmpZ0hWi1B/weRHXGVbvcYxjyQ64YIgMHN99SAGtcftTLf/jzKH1SP
         N7lmQ5HoSrnaeHGuQGCsYl7fopSgD2B/cvq+OropE5/W/Bov548keJpI7i86f/Oid3LM
         prScMWtjlW4qmvAwWt+aTH3Iy961w+1jODvdHtzt1L5H6obvk7nZYosYXTNW22cywvlr
         jUyEiJfEK7oFQEhp7hPHMaKbn7IiJFO8QgHEZXB45TrZk0xcs00l2hjd8NUW1uU0owrz
         ntS29SQVcs7WLP5zEgxMLNTL4Og13ObrVvceVVcpleflNviefAuFQgFxwynup8isFF9q
         7avw==
X-Gm-Message-State: APuU4Z/x9eoxNtLdmmRLgvJYr8FP+MWTtBLNhygxs5U2SgttECNMaabt
	6RdCnsab/DEaBZ1tHXe+tJHav7VxlUZlPTkwgZy4ec1n3g+r3qefhki6XnDUPrmSuW+fn6T+HjU
	zCcwf78sy7qMxXLkVV2iuyfCwrat3Z9aonVy937bcRMNFYVIa0XeB1pFGIe1y56IsVb4cBxkBP2
	ov
X-Gm-Gg: AZFdTZdTTiouMAGV4CSeiOoJ2cFpLqkxPPKFID1urqcNkKc/t3giDwlNrz0GzRX5hIb
	JiaHUrkVt1vyX3PLVFgCHkRZPGyT73060eOVzlL+JHw28HyZFtkYxoaYhP/grk0s/Br8w88yZcG
	1J2QpZqdAKfvMauYeeLtkXA5/p6tmNJ9GIYTITf29uvsAnODdrObgTntNIom3gzX72mFox7BpkJ
	B0MJ1rmECJo72ZXtNwSN264bRmY/mizkXabjF9ph3KImmCvFnhoZPnMqCkzNzwT+Xjd2xEv21H0
	3vSggerOQczzRHEw0rhYAwxUruBA28sUmiOoer1D3CtjV8UmY2JlcsGFm0NlQ/AqZ69CKwONuJP
	WnHiGMRMAVyCniSltqn0l8Vu1rP5PCTC/QxXioiqR9ikAxN5HL23IsboIgzW5L93FWPh9X+w=
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e7da7f031mr77062731cf.5.1796901798658;
        Thu, 10 Dec 2026 03:23:18 -0800 (PST)
X-Received: by 2002:a05:622a:8445:10b0:55c:2657:9cb8 with SMTP id d75a77b69052e-55e7da7f031mr77062301cf.5.1796901798005;
        Thu, 10 Dec 2026 03:23:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9984fsm172416366b.83.2026.12.10.03.23.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:23:17 -0800 (PST)
Message-ID: <37e2a58b-5504-4fe9-ab69-e1844a1ef6bf@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 12:23:15 +0100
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
Subject: Re: [PATCH 1/5] arm64: dts: qcom: Split HP EliteBook X G2q into a
 common dtsi
To: Tobias Heider <tobias.heider@canonical.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-1-6b44d2dde1a8@canonical.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-hp-elitebook-split-v1-1-6b44d2dde1a8@canonical.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jtLTulKm5fjcbO8kpUi19WUPzsOsWH48
X-Proofpoint-ORIG-GUID: jtLTulKm5fjcbO8kpUi19WUPzsOsWH48
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX+APLaTkN1qvw
 O1+K2wKBdE6HarpgML8ZVbWjBDyS6QjoXa5aCo3Lpl1PsgK3M8nE/UibKblF1we9At4zeSFDRTy
 TjGd45JKe1vJrOJZVS7Q/oRrEwW/aYE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0NSBTYWx0ZWRfX2FInM3YnDwhN
 SBWDyCr5Fe4s4PMt9HImL5gteV4xb5P9uoX70A8dI4cCtVofJ4MNm2AR9oBz7v21Lit/vY6aHjO
 RyrqALecDixoo2W5GhBE2f8N9IFlQ4RnLpF0LgceNuhdHS5yBLKWL5wGrbvhkxyPCQ5P/NR3SK5
 u1thZ+EcPY8618O6WYRRkLmGyK4w8pzlp+oMLkWmfF1nIX+1BxDWlOjUbdmq7DflxEvNzlpouR7
 iKNygrZXocz8O8tGHkAaijMUF6ASvJ2iq9hZQ/cAiEwS71gNzWIGD85Ry1FceGtrAO3gMUK/7VW
 toiDECte2HLwUOMUzY7OX7HoJhepm/QMi6lcyqTdtctmR289m5WWim4gLwFEQgp2rRtL/ba1HUD
 nawG186cO8igFmRY49qYSlQx+dp9zphpRcX/Jn4gHvEgyK3NYzxZvzeOiqsopN7Xge9dJ+EBa9K
 9uCl+Frexnv85S/nTxA==
X-Authority-Analysis: v=2.4 cv=aqsnmiZV c=1 sm=1 tr=0 ts=6b1a8ba7 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=UZVSjtFwbi6gqcbjNN8A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 impostorscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100045

On 11/30/26 7:19 PM, Tobias Heider wrote:
> The HP EliteBook X G2q 14 AI will also be available with the Kalambo
> (X2P42100) SoC, which shares the same board design.  Move all
> SoC-independent description into a new x2-hp-elitebook-x-g2q.dtsi,
> leaving only the SoC include, model and compatible string in the board
> file.  Label the panel node so the per-variant files can override it.
> 
> No functional change.
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
