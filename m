Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582770;
	b=j9deIjBUF1KG/1XyTwXrsZyQ/5JEi+VDyw5Hhj8O8iOXOizS8uGjszwfsjn+Pi4nnGuS
	 s9tXodXwTKFjyZBcih9czccs+1mbeilqgeh2l+2HOa12HSpONZYAj9NaikiD0nz0MbTrk
	 i5FcyeeNdYQrlynxDNTjE5ePEgbKw7GDUQ9ax+ns8SimjC15Nc4uh2UceFnZ9zXCDPMUh
	 7NWOlB7GHIw0o4WPnc1gI/1IrYKmxb01HnMPFrXdKuyJoF78bRPzJmcaBiEE77NrFScHE
	 9xW68S9QV+DKVMTXIXsdSETwr7BVynasNoGdLe7guq6VNZxosZGZ7w9LUgp9YvuKmTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QV7e6wp04ZxK6mVBMebZ8zC9YLE6cW2yFrSfAMo7qfc=;
	b=zvqpWTGniTn6W2XnB0Z5eGl6QLXsWGfbSsUpav13BYrpHWVKVXN8J3kGxLZRsPku2HIA
	 4A5Rlm6HyjISrTGwNGehjOk2yJSJWNSzZ5m2m8irqdMJa7tCXQAfs2u2pJzepDs7fnwna
	 zrFPJx2SZIinJGfZRlm+HBS4jQgnHpQyGFsUboJMoK+pZLe76gPXLvyKmK+F2Sukfj1+f
	 uPZe1cgro4zzfuHHw+RRAKwnM59NHmA9XVaX438y09va3vsjofw7pDrgyzM0JH7Vyqx+3
	 PdDbLyc1I41KdtikPeafmAaPUww0Y9AejU3hdjdTbeQ257ku0aiQyX7mIPgyEiQDnLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="I5yeB/+7";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mr2fc5Rc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07944606A338
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07944606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I5yeB/+7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mr2fc5Rc
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q09D923042
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:32:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=QV7e6wp04ZxK6mVBMebZ8zC9
	YLE6cW2yFrSfAMo7qfc=; b=I5yeB/+76doXNk/t0NKnlHHEcjxR27nHYPuJrPcS
	BsssjxF3xmtJaBIO0GYCZZ05IlOmokSEAxMced2FsJa+vdSnpF6PNnAQw/FtyORB
	1FhWur/cDrX5lX6VBOw/BfEjP9gZqoSajPJx5MHOCo96X9Pev+IBoMm/Lxm3TJ0h
	IUQI0zE9Iafj3szuBCHaN/QRMaHsm7q0VrL/OjGMtzNDZL/40rV4DYM1/e/FjJlc
	NIJ48IHlSXtcFMDLTkDTlwgfsh+ujdS+h2zYmKW/piefbe4ZsjuI7pc5nW/glPH+
	ndKZWp3n0xUVv1F6+fi6+ELtbjiEYPdSGaZ/Rli6lVQCQw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5htpag-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 08:32:40 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844e383so328682385a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 00:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797582759; x=1798187559; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QV7e6wp04ZxK6mVBMebZ8zC9YLE6cW2yFrSfAMo7qfc=;
        b=Mr2fc5RcQbcUo1s3V2DXwZ4mIkQ8X6CBGxGtBud6waTm/iP/272VSsn6hPmjQzy7EG
         7VYrG73u/AAwE2BC0K/T8Bfx3sJpnXmJ2LImm0jN/MdE/arKi5T9IPrnU19c2kM5BNuH
         ENt71KfEDsncMuNVs/QLkIpIOeunlj5qZHFI+g7tpn72VsL3auzfCZf3hz9cVzTYJ6qH
         +Z7P2XnOrQlKNOXKh8Lj/rcraUL6ZaO5ZGEKvnQW2tl0v5ya/5C6j6oF26sfrecELcbt
         DHqi3xahzqCYsBhiFLJlb0aX9L2zw6nXzP0vYR4bHxXH9YF21Imz0ydfn7VhCFjLkW2v
         AAZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582759; x=1798187559;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QV7e6wp04ZxK6mVBMebZ8zC9YLE6cW2yFrSfAMo7qfc=;
        b=JWc0pBdWrUEJzNX6EsfuNI0s7q144Y7BwVB10S1cWp/b3dRJxQUsyLPTKlze3SV2kQ
         vGJGHCXCVFXDxElomtz3bR6NCzpq6Kk607/3wLFiVYRDozSB15fREaf/8L2JkapY8POb
         JCmW31S2/sJzlb1d8A1hiu+NQYV4SwST+RFFrCv88INHV5ytscAhMue/DzeDnQLNKXAT
         cJxXzShLr5bbUJ1XXJjjQ38wWfQgvWb5b11Rln50q7y2Q+y9czU9EJyoEeTl1xR8ACmg
         FaK6GhiG+676BmGvsMt6zrljszv4/09jKZV2kfbaHqrXv5fW7+w428K8T9O+VwNEz0iO
         6pzQ==
X-Forwarded-Encrypted: i=1; AL+hErGg0TIf+cUAetgz7iQhiECUnL3yFukIOwL8hdj7Ir8Eg37FlzCB8bBC8UZSWqg9S46EIpmPytYmcYktRzeL@vger.kernel.org
X-Gm-Message-State: AB4q+uFRrgKeRQ0oRNI1YeOgmwzgKTyhgH14ovwqWj4i2Vmv/tYqbplG
	ZwyPf2rxmyM+dg6uEkpNXQgf/De6x69u8ib/BGvkQKOKtPIs4DcKEKdcXvtMsb27JkVngqLBXNI
	3QcCt7OPAFqdIiDK6fGsH+9TDdjOVwUg5s2UXxLCAmrInqtzTq88j3q4MTnsphMs1XZTU
X-Gm-Gg: AZFdTZcRdl101leY2+nCtj1BdaqCA5vXthF/fHgldB7lE6woiuDV5OtShRI1pBsWYRx
	pFuqOnjaFBB1296HMSaXRu3VDef1cGU5nRXmDuV6N2x1KjjiUJoUvNZc6Dm4hB6ofITknCxuQdf
	QlaEuzwaXAgANrPZ1RjUUZrgMrzSwwAFQ7UQq3xIEVV0fpYS74WWC/S/5EjMkMjjFSlptSW7e6r
	rT39GywO8VyHIXFz3RljJCSHAE/KwYCJvoHeec4t09lu/dYcdEzxgYa+kPhd8IMTbA6i0C3DfYe
	YguyF7cbNI9HEO6FaNB9g9hzRBdvJX3LLtKcdw2V6MC1ZpNO33pdy0H62g5HUldpXZuFAAwtT9p
	ZwU8B0ERLJurH99tvxYKiI5RnZXRbS3ZqeIaOscnaZottgT+R1v9qJqm+pswtWMPrv1pTVoulKh
	s=
X-Received: by 2002:a05:620a:4543:b0:93e:c12c:9dc4 with SMTP id af79cd13be357-9504e4914fbmr308619085a.68.1797582759065;
        Fri, 18 Dec 2026 00:32:39 -0800 (PST)
X-Received: by 2002:a05:620a:4543:b0:93e:c12c:9dc4 with SMTP id af79cd13be357-9504e4914fbmr308617085a.68.1797582758467;
        Fri, 18 Dec 2026 00:32:38 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e75a6sm17934132f8f.52.2026.12.18.00.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:37 -0800 (PST)
Date: Fri, 18 Dec 2026 10:32:36 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH 2/2] clk: qcom: gcc-msm8939: fix the 3.072 MHz I2S clock
Message-ID: <zradsjdgaun5iso6yhsonfpjp2qj5qr7zrjgpah2hjdulkgwcg@fntme2q3dva5>
References: <20261218-fix-msm8916-i2s-v1-0-7bdff80d3d1a@oss.qualcomm.com>
 <20261218-fix-msm8916-i2s-v1-2-7bdff80d3d1a@oss.qualcomm.com>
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
In-Reply-To: <20261218-fix-msm8916-i2s-v1-2-7bdff80d3d1a@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24efa8 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=DLSoS8EheyRipQ1zfRUA:9 a=CjuIK1q_8ugA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: GPgamnDWAc0Aoewli-F-fu23fspKmP36
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX8pMS25f4ck9k
 f58SOkmeTzhFbaiGHHwT8wDrfGvJHjgf6+HPdKw1vr6TgolKyp0JIfD3fxEy4y0HiPItNC8MSLO
 YDK9JQkGZInuuXCRP126sjbwJfdkvIqpAAThGJ+RM0NonWUHvwN0vcbxTPeFUPZCJ444ISCI6MU
 qtL0uGtbK+RIMNfFgvyAlyIfakseFcP9mvdaD6LRsCb9DznjwRQRyEgBarkPRnfYarumDFbQ5fG
 Hkrx4etLNSD+Wjxdsd2mOgQZeNkH4nhpIcFeemq4/iZjkFNT0/AdoJTxyBgYWTKPQLOon7YJfrO
 +HpLh29zWG4DdzckEyUeprJFdtudDagygH6HBuUKoQZumhgmVJUKoJEXQREDOlgxDXphoP3HCod
 ikd7VKdfHcioXskuOH+2NpbfgY0AhWGtxo66PStQWqbUcUWSE39MhOS0VDJtDazEE7jtSTUbIEZ
 JmbwadcoKpnX8fDcKDQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMyBTYWx0ZWRfX02TwUT+iKhcF
 9amlC7qO/v0n/2wnVp+VkoBnGax1xYTF1iw8GxyJooI/FoUSttBby1xfmaXVo/OfJGHjhgM/hzj
 By8/xPoBNAV80IKN1jqNVIFLYctB2nc=
X-Proofpoint-GUID: GPgamnDWAc0Aoewli-F-fu23fspKmP36
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180033

On 26-12-18 04:59:37, Dmitry Baryshkov wrote:
> The table has the same M/N = 4/5 for 3.072 MHz as the one of MSM8916.
> That is too close to 1 for the MND counter: there is no suitable D, and
> on MSM8916 the clock runs at 2.304 MHz.
> 
> Use M/N = 4/25 without the pre-divider, which gives the same rate.
> 
> Fixes: 1664014e4679 ("clk: qcom: gcc-msm8939: Add MSM8939 Generic Clock Controller")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
