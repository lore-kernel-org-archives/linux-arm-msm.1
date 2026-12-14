Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252312;
	b=jBblGzQhFXbxS+NOIhix1Ew/WuXQ29w/iHdkOTp59rNNNk7oB79YaNoV8aqB45Kybt/z
	 DadIBetzuhBbg3uo+66ERMvbTHBPrO7kI1xCOlIJJZwx1Io5upOINCSUNNpWRSTE9/8W8
	 uggSswJGOFf9rq6G57RxFKLaoC9e31gSNpp3qjVNZmENtC/1y0oNkry/l+IUchV/CTOrP
	 9Q4qhTU2q6CTj8Pj9F9KkKhLO2dZDrdHQ4/7Uk9heWHSWU8F8LfYD/lwl79sONLTJ6goH
	 XwEfWgjstAum2xc4NUwUvkXi6ErlWgSiXrMdLg9r8x5vbyAmFsYXFJS1j1MK/6Ly8Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pqzT8NqYDhSciSsrVZpGTQ4zsmaA1TEDNOmlp+Nds8I=;
	b=q+AqBq3Bk03iKzKEcS/AGhAv9+X4CTrfm5opcZp09Ksr/a0M7hNmhPmS5C2HAgk+C6Hf
	 iekQN4Q7/HPU/pVYno3U4td0HrOx4xxMgOe+Ft5SVOih7ExSAbaKTw+0wCIhYcohxWBCw
	 vfk76mDXLKWVNf+JcwAg7dgdmsbKFyLUF0fDoungojo80Gzxd9oYwBBuay6uu8DNDbsbU
	 p4XrXMJakVO26bKk+VpysEU2BBBj5BIhj3BuMUKklZrUvhr7QFTIaqn0rn7zLQgNV2bfq
	 3bt/DB1xzfc1vdX5BFkxO8FBvkAyCH6mtl1ZNJm9ZCEfAyiPtUB5YPHPupC/jSPSxAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m3pgrtnF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ac8RkMWT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5549606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5549606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=m3pgrtnF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ac8RkMWT
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHKsj1197363
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:45:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pqzT8NqYDhSciSsrVZpGTQ4z
	smaA1TEDNOmlp+Nds8I=; b=m3pgrtnF7tAkTqUKB9HbqrWw1rS4SKk+idllg4BA
	+sDQN6K2yeCIbrIdfoLa7jnemTLVUQx20DLLzlc+Y1fi43Ow8RXV5ASmIVGXJSrA
	9MxOT0Bvs490HyalVFN+Mezo1SAN3iiInUpjvB2ZBXPZl1uttYC5kTxNJBtZmK+r
	2KfvnYVSOZrmvpalUZvo++9gyJ4SO4DhvGCdWRltSNYvPQZNQAN6K7VZC077APSx
	sQTorgvlOvNDVCeB16cR6tklIPMoZ9kQ5FXz1ucfyhidURnjpQCjgvUYG3voidpK
	nTg9ZC8Zxv48gDfsWXWdnKIUE/28pAyQI0GzrypH/mYVZw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf9f8b4r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:45:10 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eae7c48b3so28362501cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797252310; x=1797857110; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pqzT8NqYDhSciSsrVZpGTQ4zsmaA1TEDNOmlp+Nds8I=;
        b=ac8RkMWTnqhlZ9Dp4QW/wonqlD6rng76rm/IkiTGNAnMfqHYYpI45dT/Wlpb3tupLP
         IYCryE+WoKBg/MxFMlqptbRmL0w38cAOWcSa7a6USGqn0R5W5cyLRcnjlZ1t7wE12mCj
         lm6b7aVne0KJiS7RyD1Zpm9P4kKzWZPcibgTR/Rq8T7NAABXdUtcywUDb8u/5RuA/iye
         jCJHWYri8OKw6GZuwOW0QcpCA8qIBkz3y5kQr2M3gm4Df05OfKJKjJM8EM2TjweN8Uh3
         e/VAOWUdz0zJOs/tqq7hGC36Q54cx6Wf4bBFcM8zAFRYBU2tphLuSCV951dbwHk6cViO
         8vIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252310; x=1797857110;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pqzT8NqYDhSciSsrVZpGTQ4zsmaA1TEDNOmlp+Nds8I=;
        b=n6yUtNcalnMOwBY1C6FluT1/gIalEQ1oFoFiGX+aZtrPCN83Gag9Bs7qN/Ab146bHu
         cneLip9N2YyMWBCepib/qPmDOM2jNlMVFCD+7URMnKsKpYp+mw/otFjlJbBMZufaHnzb
         lPKZdd9S4KE+dKvgpkispNGRs+jK4nTc2mny71WiX/fi3FGql4kjXfKlFalgNqo/ApKT
         FpjE0l2uXwA9uoXwOPxYg/9q9lTCi/ry7zZgiX21UvIQG1CS9Om1sGlv2UPwNNC8oXUz
         676RrDlhZ7sVE9xJ3Lq7Db29DT4AB7cZCYo51vmS2No8/qrPhoQTMYmuKL1FHuzhDJ8Z
         mHRQ==
X-Forwarded-Encrypted: i=1; AL+hErFEQT1oxJFA9bNqsKsHyxhnFalz2D5S90/moZrRdQju12PgP8nlNo8QqWHU+b8D3Q2hhqAEUK+U4r0+Z6G7@vger.kernel.org
X-Gm-Message-State: APuU4Z8ULNRio5GILgBVPi6KHHGq7ycP7YYWiEuGRcJALSGCHwTigwRk
	hLQJpcc9AKM/t9zCQNY5CLceJdCawPJyv3Ap+FFvL5OQhqhNBAOmFuJm4IPBCeaILvXacwDgvdN
	XiU6QsphqaZRkfqt+utvpcCoPphU8oNytDfd1I1SwZ3miLxf1FJQQ7oHNdhdT9MRK1hwE
X-Gm-Gg: AZFdTZdADF0ycvr9H1jnK9YWFKG8TdbBgqZTzIQxB6LfOm+B2UlAD757oioumG2ZyM+
	zxk6olzBfOlPMEZEsYla2w5fYG6p0TrAm4+ZfHLyV4iCeD6mCrKbMImhmSPoPU9+gOdSLe57ONW
	+5QJnCA8qwUouSkNwvir2xbsnDaOjTef4SFFEGnZYyOLjUqpGfaTrsQuKS3/G/Mzisb0CD+u2im
	QJ03+3sQuSjxy1gm+IU0v0bTc5ES/5QSL/6th36PiipPdMsp2xsbes3N0nvZELjN8Hv/Erdm2T0
	UPDmeJHtgwrQP80npKgLbqb+5b9/UCJHqFATf92emTw97cusH47Xr7yTXRaipit+E5UA0EPQ39u
	X2pwMEUWYOq28o5w0wXgOVft8v14r33VecZqkEzv3Sa4nQE8f3LRZkl9WBGs=
X-Received: by 2002:ac8:5988:0:b0:560:2aa9:f7c6 with SMTP id d75a77b69052e-5602aa9fbafmr8050091cf.32.1797252309794;
        Mon, 14 Dec 2026 04:45:09 -0800 (PST)
X-Received: by 2002:ac8:5988:0:b0:560:2aa9:f7c6 with SMTP id d75a77b69052e-5602aa9fbafmr8049161cf.32.1797252309105;
        Mon, 14 Dec 2026 04:45:09 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd867866a0sm19526245e9.1.2026.12.14.04.45.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:45:08 -0800 (PST)
Date: Mon, 14 Dec 2026 14:45:05 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: glymur: Add SPEL node
Message-ID: <cj4hteqkoce44iq53zvphpesenf2vurud2ogbfdhjor4l4lsnn@zir3nhn5jfjb>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <20261211-qcom_spel_driver_upstream-v5-3-0224cd457550@oss.qualcomm.com>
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
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-3-0224cd457550@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX4UFDy2ShTRNG
 2eEx9Ylz9BckqcnkmH8VczGXBwEaAW3QBiphTP7B0Y1YRlLmhjQl9j/Ss4lRsHseLonnUNbXi+h
 cZHpONNEX4YDRprThBCzptg+5UwNOpfORMzzqJgL+q1ev047Kf2fCqlL633SoMRmSG4xCZtANoW
 JwZ7hjgIX3NUHOQzCZWK+l65WXagPmSDRwQ6JrXwTnoHQOEHUiWiwBJrdv885/gL5XQeFed4jj/
 6gZz8Lv1ITrDrzycio6qnORBzctvHYXMDMWJCGUAlpAJvRnFbCGY+IJ7GP7uNm7c9cslrNrQSns
 /Hc3sUyev9TnSUrPFIqg3mgWqJI9MbW+PRHBJmUI8ZgWFX/L9Xtg7zH3PhN4vdG+eHsx7Spav80
 HI6WFPPELgSsB9mm879SliJc8vDgnQq7oUwx/jGorJwnj6XXJ7993sKOti5e3bLA0DUfJDxgAVA
 2OKhP3cu3qTZtCg99yw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXy9mwqZlmrBQV
 4qb+S0UK50KR80lSNPxTKR7bfewJDn4cws/QKkPhOSenTPXmMu2o4qlLqxV36IDockqcgRZiZEz
 SotQPlRyMpeREkirAgEyS0+FsaB5kL4=
X-Proofpoint-ORIG-GUID: r1kxnES9225MmC9dZ1onfdEMdO1Cj3QE
X-Authority-Analysis: v=2.4 cv=Ds7Da2/+ c=1 sm=1 tr=0 ts=6b1fe4d6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=FE4CwWZ96w3AaQtX72EA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: r1kxnES9225MmC9dZ1onfdEMdO1Cj3QE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 lowpriorityscore=0 impostorscore=0
 suspectscore=0 bulkscore=0 phishscore=0 adultscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140050

On 26-12-11 19:48:49, Manaf Meethalavalappu Pallikunhi wrote:
> The Qualcomm SoC Power and Electrical Limits (SPEL) provides hardware
> based power monitoring and limiting capabilities for various power
> domains including System, SoC, CPU clusters, GPU, and various other
> subsystems for glymur.
> 
> Add the power-limits node so the qcom_spel driver can bind to it via
> the qcom,glymur-spel compatible.
> 
> Signed-off-by: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
