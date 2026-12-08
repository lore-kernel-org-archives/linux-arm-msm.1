Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726431;
	b=LNkK7SOfBAfSlK+CtbRet1vLeKnklrvNwQanMkc1oV5scRV90zd89ukVyi7ZPGJ4aZgp
	 +whKGJzqUpLxrWwJ9c9riNdb8PFqcRotqRYv22fUMLUNjoWL9PN/gif0KCNjbo7Qjpxmo
	 gql+qsie+fT/f042VRxqR977nJkaIQojGqIlrLvjS/xrNVhGB1oIyPKoa1GmPNxP4iK+v
	 hnmSw8hfOi9orK6Kt+rUWQa4r177fhgISTzD4XReM5hrad11N/MV/6g0dRB3uIlxslDSH
	 eHCW4EWC3/AJMGsLbuKDtgCrSSD2ynkWtUScEUiQvY0B+AGluD0uZSW6Yb1jB++lK7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726431;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/QtM5lNp2IMw1QFJhpo8wvEBaXINQMGquDg5VG8NLP4=;
	b=y2cCANovLp76O7uCY+mwAf+oDhkOwARcBX60h1Aex5FSAfNQGjlEXEPMhjzrJVJfBJB7
	 8DTZvmOxTycKXU+3e6Y5ZkzFu6zlXbrgaJVqG5C46G4QLMUH43VG2ongHKSyUHMEBpQTH
	 ok4Np/MqoZag8AdRpgwQp+cu4FNPFI0hYeRYthS+VYGd9SQ9dlH2DTgfFAkjMdBFvQvP6
	 G4iWkhMX8a7lnOZ41bLppTw/qVSiAkJUM4LFcEcqciSkYYU4IxjvxBC+vd6HbEDTk4hpg
	 g3u9QQnAbzneqjNyWthxf1sewbsT9YSUe0OIPMdEU/G0s4SLzP1XMKJI7WYwWYZvhwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OkJ2G6gk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VgeDd/ja";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49312606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 10:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49312606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OkJ2G6gk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VgeDd/ja
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B886m3x1745463
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 10:40:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=/QtM5lNp2IMw1QFJhpo8wvEB
	aXINQMGquDg5VG8NLP4=; b=OkJ2G6gkZvJs6ckhXJ4u3v7oTO+jQtapwB5N7WXA
	KLWsEjbgtxd1HrHNDw0R44/2dOJsHNeqbve5tw27DJv+6vqcz8gO7opCUjUQ5m/U
	I9DkHnFtOMUS8ghK110usFvl1r6+6r8V7A5Sfwd6lkZiUjuG8QIZITZtlYHuQipS
	mWDBZ+bsB2P0VOrSkEkkui1SnfuvFpuqmZi1FysV3iiYVeRae0SFp3OqzD6m3UMG
	CJOL2HqP18mi24kTDJWQot+A5OYtBg68U/uEsrmo6NZo6YfsP6XLBVtfGjT6879B
	ayaVcgaIqfH8+oNGn6/yGxlAVeyKSLzFzQba5iZ6jFLc5w==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3erhm9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:40:29 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-947a607ec40so432077485a.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 02:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796726429; x=1797331229; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/QtM5lNp2IMw1QFJhpo8wvEBaXINQMGquDg5VG8NLP4=;
        b=VgeDd/jaivKN5FLujJxXPlwhvAJ8cWjX4u7rV7F1EJ1CpVgUYMFE0yUFoLdsgL6O8e
         0GdKZTvoLmaSKKEt/EMx4AN2OzqSoK8a0TGXei0LJyXdXdE/yL0Qkg3PShwIWJnJk7b7
         yz8/5QQL0KXWt14CSk4ElS1MUDMsJCB1o9iMb3VFESkkZmHSBUmKAJuY4r05Q5kkiBiJ
         NDyzEBI6nOBSw+BCFdbvPrWi+yyu4jOVrNdF1UZRZZ/PE/iXDi/Nih3dBTV1D6qGGswl
         srM3TtoS51+paxuQpinOFDWJRPe6azV4HZD5vQ91xO3e1D4ZQY5DyQakAtE2q6B+hE8P
         szYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726429; x=1797331229;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/QtM5lNp2IMw1QFJhpo8wvEBaXINQMGquDg5VG8NLP4=;
        b=DA25S6KVEPamQjRfk7ZAFe7zQsDW7zbpUqo2MGGeuIv8n0Bej/xuYXr47qEh4Je/O3
         RnoYMyVgapoYDgqdbTFEI+Qu2DUb8Ey/zoI41LaKCLXOhi+k3+rMkjsQOzcF42Z85XWK
         6/yFHc2UgFZYOoxeJ2R8YnZ0zmri+FGaaf+qHoISr7IEWb5U7OnPn6p18x8bchQF4e9w
         oHWZxS121Uw0Fv1SP1dtuii6ejCXb29Jk2J/wr7CjYwDrDvh2D452n9eS+PEBNLS9kgx
         n/7UckAurkAk92J1jSvEojQ/+KpUzaKIlELG/vaeRkPlXXZX3CrMhIiRJeRdNUMdECWK
         1qkA==
X-Forwarded-Encrypted: i=1; AL+hErH/JB38H7x1aMeUiYZbGfNheu6sMWqcCG38dKlZ+9o13Knn372075ivZiqokyf92g/1KfKFIe5YXekXUWFH@vger.kernel.org
X-Gm-Message-State: APuU4Z/IngZb9p1paAeH+zl0CCC81JruoH3RANmD/l8Rb9PzP2pF6pPZ
	8yAQg1KAwpM95FWBHWfuCapvLNlT518Pbgtuoh1LliGi63YNNY2ig6dYguy6LFK9kkdCB/mnPib
	JlLpC/smPOvZWSTEtxMevPYKe2FVAcTQYDlJz7jHZnUabWqkwQP+V0UK+l2tteF20PYBm
X-Gm-Gg: AZFdTZdLJNIwDIx3RVLtaRXe+BkaNFSBxf6XJ9aG2HMhpyOd1ORVsQCyu+adlUZGyaG
	zDOIFwdNk8U4RUxgr+u63c/cEyofpzQRC9CdTtt5vMNZFrDpSwEKnApU0smhQ7RSoJKf2h0VMo0
	KZ8t2MYBRvjH4fVadIGiXzTsE6n8DbUoB/Y7i+/jtFd4NFSCHqmTXwhyukP4A3Yp9sL78EfW3P+
	abCRZjDOHiK1vFhCgpm6NnKFouAWufznTuVXidHiQjEwIdL243EuNFN4BFzbLp+Kr+TGNLxms6j
	C16jC3RNNxZOdn+EbKb/D9fEFzqaO5joRA41Q+pDasvOQ5eFbfab832w7h1sSjJCEwMj/NM2jS7
	BauhKV2a1WX3yiGqRCo7YSItgtxWNQFuHZfK5IotYb4E63ppGYICOHZ21oieq
X-Received: by 2002:a05:620a:130b:b0:93c:62c4:e2e2 with SMTP id af79cd13be357-94a82688872mr1890418085a.12.1796726428404;
        Tue, 08 Dec 2026 02:40:28 -0800 (PST)
X-Received: by 2002:a05:620a:130b:b0:93c:62c4:e2e2 with SMTP id af79cd13be357-94a82688872mr1890415485a.12.1796726427707;
        Tue, 08 Dec 2026 02:40:27 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bd2e70sm61609405e9.8.2026.12.08.02.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:40:26 -0800 (PST)
Date: Tue, 8 Dec 2026 12:40:25 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH 1/3] arm64: dts: qcom: pm8550b: add USB VBUS regulator
 and Type-C nodes
Message-ID: <l32jglccihvtaezqeunf6mnmrpxg4h2oh5hz7pzgywp3tieby5@kjcshavc5smq>
References: <20261125-topic-sm8650-deckard-tcpm-v1-0-4af33e89ea9e@linaro.org>
 <20261125-topic-sm8650-deckard-tcpm-v1-1-4af33e89ea9e@linaro.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-topic-sm8650-deckard-tcpm-v1-1-4af33e89ea9e@linaro.org>
X-Proofpoint-GUID: KUqdiVLugG8FmoqJIicftHqOrs4XnM9F
X-Authority-Analysis: v=2.4 cv=QaTzLcbv c=1 sm=1 tr=0 ts=6b17de9d cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=oCdNNIS3-XoTlIKRhUUA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfXx/AB+ldpRgqC
 /gudRrL3iBZbqLqQEDwvMb4AsBJNajqMuNK40b+QLT+iGTokMsn3XYUs8bPI0TYawFUqo7QOqP3
 d136Xa17Xx0y0u+R50qnMUi3VEd0GF8=
X-Proofpoint-ORIG-GUID: KUqdiVLugG8FmoqJIicftHqOrs4XnM9F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzNSBTYWx0ZWRfX3UazPu2iaLfI
 LbVyuY4cKM6oZeDl4oFh9qlPGzhioKpgtZCm9rwfst69NlJTipQHmR47HdUwc/oCVqYX22q1T8o
 ZXh11mitwHqPjDumjBeXWDXVShsL9Q4jzGbJ6PqRSHkha2zqqANytiz16H/BxqoM8MdyovEAgOR
 hIzTb6URcArUgzCxnlm3PhcqxzLhTZv9X+xaGSDZ234WfXZDqaMlNbZA5gy861Yud9Zh+DGI48Y
 YQUws8hdiKu3vQz03T1FCpya/sjP0BicTfUWrl+AEGxOVcIWM4htMtaFmFQl+GdTK9dC5xfYbDK
 165M2Pgh0/KNE8FYFEgOQsvPwUWSxRJj7UUoRVtgdSeJGrQtCRZMkWSrJdP3Hs6gVyfMqNJqeJW
 0Eed5db1Lu3OE910FgvIBbzUW8ItcLpjrLEzPuVpbjUK/WCsYlTAY5SDr5Z2b/BhV5TOskLe9EZ
 e2mDdaaLkacPDeTimaQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 phishscore=0 bulkscore=0 suspectscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080035

On 26-11-25 12:54:06, Neil Armstrong wrote:
> Describe the PM8550B OTG VBUS boost and the Type-C port controller with
> its PD PHY, both disabled by default.
> 
> They are only usable when the PMIC Type-C block is not already driven by
> the ADSP firmware through pmic-glink, typically when Linux runs at EL2.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
