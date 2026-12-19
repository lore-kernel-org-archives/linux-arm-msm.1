Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679708;
	b=bhvPA5lVysDftxSmZIRoAog/gUgsSQwX3fnUc0m4GS5FpCQ+poVavOQyVRvcut7+o7xL
	 iozWBOp5uAtD47CH1FnfsvVreF+cINwSJVMywHV/pENAz0k3RVVsmElHcrA4X5RevQWCK
	 JKLyu0nr8IpRruLM8Tf2Csmv10CnUDHLKdXmdKrQY4IDJleXZWLonjiYlrEFQZQdTWciJ
	 mkfIfOI4x2ZTUnemU+XGbHG8iHH87BCJDZrDnlguNzPdfi18q+NaliH5G18IeXjJQ+bP9
	 EYwTi4DaFDkaSHX11Wv19hx/FVgKn2BPVPuL6XphjE6ylZCZhjiWN5gnENg0++i2hCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eHuH4YBgbYHtZtx5o6H1t2R+4egENlPcJ0dGjFfPGm4=;
	b=aQzd+JzWa/h+a9qO+2CI8Z+fgt4wgy2K5BbGyguGThtph0KuosnApw+5JxmnVl/P53ou
	 oWAqkS5yyfKdhrzntsPIHRnb5+dLijAr7PM6pzbpVH1ebXxnTanE6Vx4jv0IQEwdB+5rk
	 2dXjweYUfbXRUwf/tvEGL4l2M3q7slvRbHdhnQlJMcckrq/6OdQGeSZ0oyoQRX4YVhEUH
	 HXbKwJcahrboNAobAWmWnk6SlZ/reRtk5jyInqUl79gE4V+K1qsFQioV0WiJg0uVdyTTw
	 MPVLJzfbcWC01GtixiI5xesCBfw7IXkfRuncMYyvGR4ME2wxkaZsTY/SyPDGf71iQgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ma92/27V";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cUuKUpmG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7D3606A339
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F7D3606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ma92/27V;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cUuKUpmG
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uYwY430555
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:28:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eHuH4YBgbYHtZtx5o6H1t2R+4egENlPcJ0dGjFfPGm4=; b=Ma92/27V3T47MIwB
	qR3gZAU2jCBjbg1HrglRpCKpQUG+7lZJ9BqAhRlD4JOIn/2sQjn/f3ti1UU2frnX
	it5BsxqJZLZCR5e+PurZdat+r7u5xIa3bS19/8uZUCcazCI3VK4g2sghrsTQktPZ
	rqA28FCn3MYz1j0oaU+raKjFv7ttETJTQbnakgqxFWy0fAv7y0huDr55Q7b1eENX
	M9Vzyf4dZtQHyA/u54kvrWXI5VJk4g6bEBt0vHck11ez7/HXBOy7fLpDKbKqgfdI
	nQq/7RU6C/u1wAOb+yG42hgtufsICrvVh7nbNEnC27NtKZaeYII6zIW4Ls3C3jfw
	iUz/hQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrryvu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 11:28:26 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5602cdecf95so5734151cf.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 03:28:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679706; x=1798284506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eHuH4YBgbYHtZtx5o6H1t2R+4egENlPcJ0dGjFfPGm4=;
        b=cUuKUpmGRld+gx+hYGklGJHgj4apiBYBQfz4gpOM0ySORjJ/nCgr5JRDD53Y/zzox0
         yNSuxnCRmRY69xXrCqoquthfjgWGDh4/9Jsm0L0dXLegQrMymC/6GZrGXpbV9Tq3jqjN
         carwmbNsf7yhqhfRww98Dj2fCuQL+3k+H2uqJhpXRMy8p3ShpljrMlRbufAo9VlRlW6F
         tptdG1us/4zgqTfExSEBXuDNB6DRbPj5evUfY8GmmKivBAlpS5JL1hkaRYVnExbZ0EnD
         YI6bvyx6W+NSEjZBaWK5KPjr+V4nPS4dHGLkRWALrsmkI+tkRv/k2bAVccyRXLnVT6mp
         JwYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679706; x=1798284506;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eHuH4YBgbYHtZtx5o6H1t2R+4egENlPcJ0dGjFfPGm4=;
        b=P3J33sv94rk2hoyQn6DICrB5Q7frb876vlbXNrnGEVDXX2vLXmLuLPSzniS2OII7da
         Pj5H9goXggDPcLJWJRgt/me3pshJoAyc3TOVyZ+eZyaY5X304xNGYiOfj7Gya7wqko2P
         5Dxk/HcyOLQyh2yzA55yf6zDyjSPHdN/KPXjHVsqqYq5dcXzd17f49sZCteAoJzs4xuA
         1UqmdPFvD4JssxL1Dn73zw+iZjyJ5GfDGBVwOPpJiVsxwur7OARv2EAuwTkkdyi1BpQy
         ee3/sHTqI5TlAt+z8ODRzwdQUTLeUMCjaoo4ec7HWtApcDqIleAnJi4+CxYjr7rA56R/
         KCAA==
X-Gm-Message-State: AB4q+uEBDSAFgClTXvCB8wFgnv7ufA2KVRKVC8Iny2YGbreaIDzdiMan
	WsXG+NGso36naUqFFsKlbCkXiqnK1usBS5Q4fw2uCfO9YK0sEaIv/MxsPxRlmWxNzn52AIE04LA
	Sx2MmnyDU2mv7oTBgs/AD5gsgJ33DoCznmP6Ma9D6F03s60W0sOpNoxatTX1g/b+VABPh
X-Gm-Gg: AZFdTZeQjdMWVSxY8fSUey2krM5CGRxjedG7noaW3DPAzSicKGGkiT4KD7HMEbxwzl/
	S0t2+He5CdgWXBjRFvtrFqNzbmAMJbt+rhrCZJzVJO/Wlc3NHPw/aBO2+J78B+aHbV7j2fvSV+i
	8y25UO2KqgevWs6jEpb2PAm7T6lj5RZQFH2P07M2kvIwLoe4wrxdJtsUYyojtD8Wau8BElO84gT
	lY4ve0hCWV/LvqWOYT8ovPQ9HD4NB9PEhJy05k0uz7B1QhrbXPgWblnqelpBEc0lk6hx65PF0wq
	dG4bxu4ktePFVL+pBuRHVJHuuKNUgLZ3E/SQdKPOMZuPY3Mr0tTAdDcTFu2LAfAasx1oKQ8ajHu
	6jAQCb6JH+hZ5VVb9bK6OMb+IMdLjBGUzb8rwqUXtMNd3PDhSND3Jw2l6Nfla862gdv7700KVgg
	CuTiL5Eg==
X-Received: by 2002:a05:622a:a290:b0:560:370d:1426 with SMTP id d75a77b69052e-56072e3d0d0mr465441cf.3.1797679706079;
        Sat, 19 Dec 2026 03:28:26 -0800 (PST)
X-Received: by 2002:a05:622a:a290:b0:560:370d:1426 with SMTP id d75a77b69052e-56072e3d0d0mr465041cf.3.1797679705537;
        Sat, 19 Dec 2026 03:28:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65de1bsm33612566b.81.2026.12.19.03.28.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:28:23 -0800 (PST)
Message-ID: <e16b5512-6016-4d13-8f60-a76539cd5423@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:28:21 +0100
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
Subject: Re: [PATCH v6 2/3] arm64: dts: qcom: qcs615-ride: enable ethernet
 node
To: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Yijie Yang
 <yijie.yang@oss.qualcomm.com>,
        Yijie Yang <quic_yijiyang@quicinc.com>
References: <20261218-qcs615_eth-v6-0-540d2af629e1@oss.qualcomm.com>
 <20261218-qcs615_eth-v6-2-540d2af629e1@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-qcs615_eth-v6-2-540d2af629e1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX0FPjHcvXUxT8
 c6wJllR7NJ+JYGwE6xBA8wDwFrgLvvDv6R232jFzbdh5jSCVRU8HmxhIzt5djpySkqC05nv9xFE
 lF82xAYXfHaO+3Cme69AGTYH+sViQe8zdBjGo28UaAE41CgbWYXsA5fUj1sKGhtk/LBZVLdzrS1
 Zd5qGzrRXtd2mPweVF8AeNlvvjyVke87uUEzR8Yd5DUUgIxiK+gZEZdl0DpIMzdkZPVaPyBlEDb
 JrY4abVyua7/WA4PDx2RZL0HVJLeSLAJFGE8mw87yoUo4Dh4DkDzwpuFJnvpJ2MhYGRW1hvheUc
 GJs1GoghkFqpJ8+M2uEQq0kJ8N4x7jpZdYuMPVvzAxEGtkF2oFJMAl5+Yn3l8O4WifURMW3F2sJ
 z4n3NxOGu+A4dP/P3nU/f5vNT+n7WTWpBKBM5oJiSgfSVc5R98XUplp1Lm/KrRYadIMNNyZ7ZOT
 aJD5+YlBZLKXAopjGew==
X-Proofpoint-GUID: zPua0SwCrBaOfA4KoG8aItWFOdJs2_1V
X-Proofpoint-ORIG-GUID: zPua0SwCrBaOfA4KoG8aItWFOdJs2_1V
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX/PKvH7eXenT5
 uoFgK9IsS0hiq5g1vr3ng+B80G8NU37JtCkBnLWwr2o4twm8bPPN1kmwygHUnDnrssGzcpLR++V
 hB0CYV3CdUHyPQKIy6Zo5lrXFTafy04=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b266a5b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=COk6AnOGAAAA:8 a=EUspDBNiAAAA:8 a=huH24_qh7wdzIttrZqgA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/18/26 5:52 PM, Mohd Ayaan Anwar wrote:
> From: Yijie Yang <quic_yijiyang@quicinc.com>
> 
> Enable the Ethernet node on the QCS615 Ride board.
> Configure the RGMII PHY and the board-specific interrupt, reset and PPS
> pins.
> 
> Signed-off-by: Yijie Yang <quic_yijiyang@quicinc.com>
> Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
> ---

[...]

> +&ethernet {
> +	pinctrl-0 = <&ethernet_default>, <&ethernet_pps>;
> +	pinctrl-names = "default";

This can (and should) now live in the SoC DTSI - the PPS pin is
fixed-function and there's only a single correct assignment for when
ethernet is enabled, so no board should diverge in my understanding,
whereas the PHY setup may differ (but it's now contained in the per-
device PHY subnode)

with that:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

