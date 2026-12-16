Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414394;
	b=ItUgm5f1LEpOUHvFRepf3GtlQ+az+lFx0+HsCAyZKgCCPVlsKW/oEHGoObw28giTv5Si
	 hk2TiP0xw55GNDZO4VSrDIj4vwNKw2cfmAiWZtHfW3sSR3M4ejShnv76nQTTODxduuYM0
	 fHl4j4WsTlE++bjzMQFKp6IQO3U3e79SNfZeagv/wNvlYCLE9eJuvQ95gPQ06HhTzltQE
	 4uMYsqt0jYoEc3yeqvHJ8q+mpecTinQvkDYapUWUpMdwIOGH3zU2bwp7pLeQ6Qdzx2ESX
	 lS8ZorFacXSQn6SFtoMZFFsG9Fp2/uvpmnIa230zadN9kEF1ySrLUj7yOygjNGqOKTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414394;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kQEjM+UAWtpL3Bqmw7y8mgogKlGNKDGVkCGvCOW0LNk=;
	b=r2wVJQP9uz91P7BMZW+cAzTb/Z78WJ7Xb1rdQbmi0DR4iYtrwzQ/NcHyWxcsT45qr4q3
	 2WkVXyvgHWIf11Ss3vvmmXV57nd4Wn3WkSHzDZpPnKvuyJ9eM7crvs4dLA2dZh7yWsea1
	 Z7cOxyAu7nRdwpb5of4GgjMJJz9mXBiCZ02IOZlFUUYsg608ywsnjbX2dLObn5YggY1tp
	 mVvtEf/guXsAH/zHFdTJUmXsRZlBOf7WKzTvxzbSfoBghGW9SI2LaD0T7DOJYE9ntFHDO
	 EWV0OdmDfi+utJJhSLKtg3CRxLNLfHDv6ZLWCCurUtwu54HcBtQ1MIhukzLyMATFmBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BpwuMyzT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yn5nSxTb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF5E4606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF5E4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BpwuMyzT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yn5nSxTb
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BHlJ3827996
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:46:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=kQEjM+UAWtpL3Bqmw7y8mgog
	KlGNKDGVkCGvCOW0LNk=; b=BpwuMyzTogogfFR/BoORhUl9bcHphZPdZqjsRwRp
	67qJUl4pxZBRPWKb/1Zn2xXD4cZGZf8jnWZD7H1VgIOzGrVsVeykpEgY5FbyxnZ4
	ilyUHniFUivndhSMolI0xLwKHm9+0/1Loq67FHWCG3SoXJD2Ex+jApMMW+S4f2HV
	sf5smY0uLinE0deHeGWz2sTuB3lwGnjiy3J1Da8kvofIY3ezXjJfDO8z3qQvc903
	zGsbeZDwpazZrNbT2UvtWsVF+ZPtRKZYk/ltoKjNzUaaXsQNfbSmSqtVg1umVhgI
	cQ/4JHuhccZmkDfDKcuWQPqa8gGUTATRz/5xqtPyW3MYEg==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f37xy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:46:33 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-341eff9e381so2957534eec.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414392; x=1798019192; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kQEjM+UAWtpL3Bqmw7y8mgogKlGNKDGVkCGvCOW0LNk=;
        b=Yn5nSxTbha5lZZQm04hTNdUxSlEtTE7AkHS34iJZ7qCQ+xSG+5ClHQJgIrJs6qkRfk
         1eHGwL8tZKTB4Rya7J/Pfdsnu8OMnt+dAMkUHF43cuDYeHS2QInkMVSev9P1WcLdo1dA
         UIVrYSntqV9XVYZmcQAABNIyM8w5NUNyvlSxw2oAbwP+a2M8BtVgZKKVcYXd4szjSVs4
         AqYaeaLfNeFUXY635qSIootnF64bxOl1PsH5bhf9rhly6MnmR34eMKzI8ktxNaqp1JPZ
         vD9FHJ7FVmJ5Hsr95xy+UUnWZWkNgYu6wh1Aed8H1aU4saGzzGtUvTVCGoR4pnVK2pXO
         xt9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414392; x=1798019192;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kQEjM+UAWtpL3Bqmw7y8mgogKlGNKDGVkCGvCOW0LNk=;
        b=SYNhrfbQ/mqRDOm25jH9fKGYgBSLPT7K9QrLfM+NqlSDn2o5XkafrMlhffGwBvqIoI
         9D1q3Hci1jSTIOSFdeYlP9oVE/YM1pzwI60lPCeV7JSETo+lJvzrUbdEF6PQzDyvZ1hQ
         t5pSrBzPoT4Kt5ONCXvcgjJZmL9kcvd8myfjnB8Da2eRQKPQ+FUATFbQfDe5oWKP2aeo
         OiHhgtQUVSxMTJRA+F/Q+pR+dT8wSjZ9NdSbFeCiezCnuUgylLnHFxhb3O4i6C7fzimL
         VY8f1y0krFIWHT1gDNoXU7X2mTjzO3wf141xnNLa+UQt5HiFpsKyJI7W0ZHlF1O7fd5r
         cFOQ==
X-Forwarded-Encrypted: i=1; AL+hErE0bK48PuVtXMQT1HQNFZOKTQglSsosdzdeIXI0xxg7oaQ/fgEZXU+54PmBe3XjYPCKDE4CXA+DNY95cfVQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHdoBLDU/ZsagHjIyGW8ySTftk5ufP31zHQhe5Vf/lgwJwUoEJT
	7byPDvpPrRSj+MiZWrahRHgeytuo51yrAGwjWKF/snm3+VwhHBtZjqAFdul/trjZIlIeQvtIGRr
	K7/XxqNNs3Dv9Y13aVwXK0wgD/CaEZmBFXw+ZCTcRc59lpga0/dr9aqXlW2SeXNy4Njx2
X-Gm-Gg: AZFdTZclYjITZ/kNFiilDq3G3VuqZlY2jgy1Ce9nEQPcTaoyjg5rUQAC6bk445Ne72Z
	TaXIQXZ5CnTN7Ms3pbeO/SsG96wSYkpcs+XjCPkcYExEJJPIW2aSHQQM4WVSodsHnr8ZOFM8CwM
	Ebp03R/ccbOd54+Fa97igbd4NCaaw+/LidtUUosOgyU2uVHmChqtmukhafYSZChjo0bVtVUA+Sb
	z6HC84PQBOhTra4Zk6OXxgFZJAiESjMa97eMg+qTgqkSCZwF2HYBOj1uKLjQqVU/RJ8xdT8gzgc
	+cKL4cFcskPQyvkisC82uDQ/e+dpTWXz3GnYl3DeLL9H4F5bueMJA0cegmDJS/8XXMUEH80My4J
	bxCXO/6Jfq8n7LqalrXS03T3k61BPcCn3mWQmvJ5ujzZbs0Sf1rS+rIwWtklSUKqT+r3JGwPsTe
	J++OCy9iKn/Ck7QlmI9M9DtpTV7g==
X-Received: by 2002:a05:693c:3946:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a575faf7amr2175273eec.5.1797414392289;
        Wed, 16 Dec 2026 01:46:32 -0800 (PST)
X-Received: by 2002:a05:693c:3946:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38a575faf7amr2175239eec.5.1797414391589;
        Wed, 16 Dec 2026 01:46:31 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm12612452eec.8.2026.12.16.01.46.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:46:31 -0800 (PST)
Date: Wed, 16 Dec 2026 17:46:25 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] arm64: dts: qcom: nord-rrd: Add lite variant for
 "AD" SKUs
Message-ID: <ayJd8SiM5PAphygc@QCOM-aGQu4IUr3Y>
References: <20261211074334.988348-1-shengchao.guo@oss.qualcomm.com>
 <4091a7f9-e01f-4160-809d-06b39b5018f7@oss.qualcomm.com>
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
In-Reply-To: <4091a7f9-e01f-4160-809d-06b39b5018f7@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: RQjZSG_AS1jiZQMd318dNkZOOhVJvgHx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX6n8Zu9V+AvP+
 7YwD6ce7LVkiEMtxQaQN1D3jmn6cZjuZTb3ue9A6SGCDFehRjHJ7hYXhg8TtaVxCI+j1LR2b2ql
 ZIY3t0jC0zS4lpM+C73XRY2vb8uSYGEsSgwBZ2QZy2btaPyzHBD8CVkwYfllj+wEvG8GzRaofab
 /zvlZTH+zyKQ87ULqrtNdDtS4C5MNx8wSptqURgha7Ks4Kzufaeba5SvT3Cq/E5a0Pin5kKMG5Z
 P+aHOq9x01q2D+HqRhlhsl5GoscMg3CAG9KIfhF6Dn5kSj+bJtRGjfQQGowBJWoUlpVwb4K93xK
 Uz6FS+vD+pq01pQ8mzb9lTkECksgz6x+8nJRM0iwuJakrJGJInAzziXs3MBMVHXOYVgResD1hzR
 niaj4vd9/8hH0sDFKUlR3Iwzvnw1vWZT6IahQoWb3Km7aCDSkBesfCc5fGYN8Ic7j8nhxRKnLWE
 asTLGinbPvP5NNXhVGQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX8C/S3nSda22/
 aKpxJhL7qfMRaanWNFX2frVZGFLcUJvpxZQ1E+XAFDtFiGRWoy3r9sql9Dxw46dur4R6wL+LOx0
 gctJqy2QkLnJwUYIIGMbVkEIc//A4MI=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b225df9 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=rKi9Iee3dQRUCa_ArbUA:9 a=CjuIK1q_8ugA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: RQjZSG_AS1jiZQMd318dNkZOOhVJvgHx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038

On Fri, Dec 11, 2026 at 12:48:18PM +0100, Konrad Dybcio wrote:
> On 12/11/26 8:43 AM, Shawn Guo wrote:
> > Nord lite SKUs, with code "AD" such as QAM8797P-AD and IQ10800MD-AD,
> > have NSP2/3 fused off. Booting them with the full feature DTB results
> > in crashes when the kernel tries to bring up the fused-off remoteprocs
> > and the NSP2/3 CoreSight nodes.
> 
> Is there a QFPROM fuse we can read and deduce the state?

We do not want to deduce the state in kernel, do we?  Kernel should boot
with a DTB that describes the SoC correctly.

Shawn
