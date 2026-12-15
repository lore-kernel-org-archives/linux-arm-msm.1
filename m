Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359986;
	b=RCSGNiODNG4d8OnMEjRzNw+5+enFBO1XB5YGZNIJDGCHibO4I/TEE5wMt8p2s576RkH7
	 VtSyZRSREy349Z+xqhd/06ZvepjMmfKmQRChQWP4Pd3cPySjHJn9dxddNoopOpawU/8Tl
	 ArPUlt3b304VmEK7oFsGcled3N6KMRNlj6SfeJaI0vqe0JJNM2o4kQsWFrPlAypEpO/oG
	 WwxZTnrgRAAJ+QgtQ+ky2tFTQR46rQkYN7odkfWkZYnfxJsFnW3v28Lyy30fz+0Pg8cmG
	 1AQyeTWpZYbmTX1QW5fWoFSk7xkM1jTHEVkkn42Zq7csMvrGWlM98pVVhhS2UEoMArw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359986;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=alEFSDCSj9BLLY5PltIoeHP+84Dx7kFaokCy7MHqCW8=;
	b=ZpxtwqV2sQr6EwTMz26WDY0jNTYdIHrOmJ2F2nHe9IX/bPjK8omwK2gjviy2I+H8ufIw
	 T1GV1LM9rDU4SvnNZrlkn7PNXI87cLxSdcm8TY3IjOhZ9Vci3K5YT2Ge1lbN3B/B2aob0
	 2Gt+PlJa99keqxRzXYyxt3Es1DKBkOgKVRjSEdRtfMg2cbAbJGl8AaVvpyOsR3BHs23sy
	 gPCPIfPmn0OZaiQHIrP7WB1xaE1CeJFcj9xk0LTQQCdkLvhN3ZPd7nBf1RoN5za8w0pip
	 rRxmW+ptQLG1eKh8tKfpXZ2VaWTs1HfHpvONyjjL1wI2P1Ui3tfjw5AmO5lvVwDi2hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fKoxjO7t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A97S8oQF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F939606A683
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F939606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fKoxjO7t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A97S8oQF
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGws8l1777982
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:39:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=alEFSDCSj9BLLY5PltIoeHP+
	84Dx7kFaokCy7MHqCW8=; b=fKoxjO7tzcywgZ6MQ3xTkOBa/64KZIhnBxOx96Jx
	8JVKdIbEZxFtJbDtyRJyoV+a0YzF0x5dyePKIjMG6hZS6o17ZLOap4rLcPMPehvm
	o18+7TulYjut7CsBmvcfRPmliO3P6Z2MVboP5Ox9NGeIjhbcPA3DakOzOLQUOAME
	IpgohDne9s0G02bae/gwz/TxCXxEPPXggMQwCmvzQk2lO34sjlqMDFraDACWJ1w5
	LeDILgTQSU2xHInhuVv2OgjYO79VgZboSG5Q+iiKs38MMOeUPkfcTuo11QRo0VgM
	tOtT47cP/HUnxHMcgs0E1Annbg10beRUNgu3JbVNjRHF9w==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mkesk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 18:39:45 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54af6c38092so12857581cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 10:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359984; x=1797964784; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=alEFSDCSj9BLLY5PltIoeHP+84Dx7kFaokCy7MHqCW8=;
        b=A97S8oQFCZWum0+GJnEhrdKXmlp1jP2AKIVQcIpiCvWWXPSFRNJIpqt7ykGDmU1LCf
         McI4ap58L9glvje7I0Zq0w8amNdflqx9s1U1nU834VrCorX1PqNF4hvKJAxjBEQzadKC
         SwAuePY8aOk+kAN1+wcFSplQgx0PubHvQkMzkXFYWkP4qrKh77a37uPhxWMD6xrIILf2
         L3w5QhOOMe0F9ToKRUyM9TZXYaPF7bXJeODauDIH83ctg1cFiJ+Bf3648m38vWibNSCK
         og8L9oTKaU9be+lDWyIyMQiEXJb96xY7hTNQLzEfUZeHU4CurBY/VF41QyNW9U7rDBxh
         mcdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359984; x=1797964784;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=alEFSDCSj9BLLY5PltIoeHP+84Dx7kFaokCy7MHqCW8=;
        b=eqzb0EMnlq3NTQexuHX31WJSqLeaC9tp32L9x24jzeiraV0hpr+9OWAT2bRApa/hdj
         6o93ozgPp7jV3R5Apvv3eXRJmip4ywUKxp9duirEOAf4HGujMGinbt6Hb04uhJ+MTw1n
         3ag6nz4YaQIC0h5g5qr36GLeNKC33QReB2q6uEb3g9Zhtt7WE+RaVIhZRrpdZGt5Cg1A
         dnPxW0D2+IQ0MBf9UEvdqFfAsNBIV9z8vcI6t7ZTajYJiImxuJJ/+siejqrR0nflWK1Z
         9Yef3X8Bfhv6fPmv9AxHLWuDcvs1uFvwMw+UbmWZKWRDudSE9Tr0QfWJE7LeC0t6s/6P
         8qDQ==
X-Forwarded-Encrypted: i=1; AL+hErHnHuHppa2YiYwNCvgVv/ZPDPnEg+xcnxAe2qrzVxtqOrKGRKRtHya3e7B/ErRoTNKjPohGN2CVSePW1Pa0@vger.kernel.org
X-Gm-Message-State: AB4q+uFVfIQXwSUAelSsrM6WsoaLemgmlsC1AdI5SrS48sts+LazIIwn
	HIdL6m7DP2zRa9U6igltxFYVzD/+2eTuC66Bp2o4UvdhupqFX2dw3jk3Ga5h6tbxRgpqa5QvrUC
	QG/z8vIeRUhXWPDfJJUzagdFWEdLI3ovCqSA9onD2eT58QusJsopIYnYzbWVsVCFORWA+boJg8a
	rK
X-Gm-Gg: AZFdTZeI3VBDWU4Amv3KMlqNpTQfOwGNRXycD7mK3fmRUt6d1ClS7cM8rpjC88SKAS2
	895NBsQNdgbZKfN4rmxpD+pS8JVJj2IByoN+PMj9xFw13X64StsqENybzCsmov7wmXL52m1I1Wf
	+HUlSpG1ahOWV0Iu8E/wREpXK8oZutkvqiPCtmJ2GCtXZ/Q3YWJXNmw67rz1ct48gMG05V7H8zM
	0RoxQOZfD6IoQUeEfqg7Pco4tEbpRgDd6SuGU1TD9dI6jJy2BeIAm0ussl1qt51w3Co7yshEs+r
	wDZacdCNlgD1SGncneP8itLj4UcrsLcT90Ez78tfzzXCHn0hr8JYF7mdCu1wbbxP9xRONAr0XWJ
	6+kfGy2Kdtokyrf+b4+qjyaIok8ADRUTVK2jsx7V4lKo4PV3hYjR0rtI4zCduXPvmXvL0FU2s
X-Received: by 2002:a05:622a:a07:b0:55d:13c7:c232 with SMTP id d75a77b69052e-5603dcf6defmr4516301cf.51.1797359984111;
        Tue, 15 Dec 2026 10:39:44 -0800 (PST)
X-Received: by 2002:a05:622a:a07:b0:55d:13c7:c232 with SMTP id d75a77b69052e-5603dcf6defmr4515671cf.51.1797359983423;
        Tue, 15 Dec 2026 10:39:43 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm82486035e9.2.2026.12.15.10.39.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:39:42 -0800 (PST)
Date: Tue, 15 Dec 2026 20:39:40 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Imran Shaik <imran.shaik@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH] clk: qcom: gcc-shikra: Mark DISP HF AXI clk as
 CLK_IGNORE_UNUSED
Message-ID: <j4j3dpyysldnfac7dcs4rknto5ducykufuhqvysd62e2k2hfqn@y555m2wpo7b2>
References: <20261215-shikra-splash-clk-support-v1-1-fa343661a749@oss.qualcomm.com>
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
In-Reply-To: <20261215-shikra-splash-clk-support-v1-1-fa343661a749@oss.qualcomm.com>
X-Proofpoint-GUID: _tvTf7SXeZNgbCViB6QiITTyuvxFZjrg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX4XxgN+KsHQbf
 1OqKb/HIUpPbTIiSg265BdnCOSChnaE4u+8xAa22jlmHZtxXUk6hYNhwbn0bCSDBX7RO21snbZq
 TyksAKNS3I7GFSjeNPNuR2G6QxcXUkh4KVVy8x2u+Yv97b+R14fC8NHC9F4+QF3N5JoBZdDlCth
 9f41gaA74JTidyjUUsY1Bk1e1qTFRsSP5CN/S58UrVv1Xe63aDnewv+/AJ4SlWb1hFIZ5HOvj0N
 d16HFgT+h5aBlyOT8FXCmyzMqZfsUGOhWqQ9AK7gBbdbWSvhoN3KFq+dU010HeTjJO2IYZAuVmh
 uFHOL84Uy0JUCy9138ww8F8UXJ36uMJfl3/NDyiI62gZvaLR0y7yDierG0mA2TRtRsKQYIFqzRK
 k8KtV31xmrrELh+qwUCGRsvjYAtHOTf17WNoQ3iXtpCOU1GN6ikc+21PoW33f8MFPxdFMDJpsAR
 nlWOxKZUGAZ3gIYBo9g==
X-Proofpoint-ORIG-GUID: _tvTf7SXeZNgbCViB6QiITTyuvxFZjrg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfXwwovQ52WIk14
 HV5fX/6vH2G3h3R0pk+shAEvFj/+z3W/Hu57LkIxbhavrzjPYPT7aG2PQ3hgcBh/R73KOa0XaNT
 4WG13ckF4pqG02aXKx8MyaAA5bM00ec=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b218971 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=-qlNVHGqWvpmxHQhNxUA:9 a=CjuIK1q_8ugA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150074

On 26-12-15 18:55:41, Imran Shaik wrote:
> The bootloader enables the DISP HF AXI clock to drive the splash screen,
> and it must remain enabled until the display driver takes over display
> management. Mark it CLK_IGNORE_UNUSED so it survives unused clock
> disablement.

Nope, this should be solved via sync_state.
