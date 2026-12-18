Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585124;
	b=RmNTfBP1fm7v74DlhA442R5ZzXvuJqG4UrXLIh4gAiD2sSX1QUSHHUZB7Jc5b7nLpTGd
	 CUvvmPUOc6JThCFiU+F8w8t9vlYRDLQmDmZrCUtlIXn+WDx5DQ7MGXnT36nbviF49PINu
	 vXfGptDv/Dl9yCHfPMv3usnU2Egk7VQ3c4TNfJsn2l5n0u4k1lL6dXnQgmS/EOBRzT8+x
	 7bulfDuE9spkL6vZCv2TrYYQAsDQafEAggv1LcH72G80cTEs/RHKVALQj9QkVXWGXaPNw
	 UKPsoluMxjOCzHXRkfVVhu7tCqfTnNGyKukX/xSJnqeLdfudX708YRBywofesxl9zlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585124;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pT9uXfhldQJ5MsalqUJmLIIne1qZcnMCt+mAaM96zsA=;
	b=LP+TRh1nBBpjHvKETbieQb3czAmoNK3ejxArGDnMhIoISmf6FXVx2P7wXRA2jCVSxrb9
	 VwwG4l3LWBBGXNNFgpBsfmA2nOPhJ30Uf/tLvXO1OnNSYWxkx1TK8kAIUGiPObFJD7Lo/
	 1VMmvTUsQXJ8YmDjPQPmY39n0iQoWW6jmBOAXREgALyoQXHcvjaG7ux5w+rLQFjH8fC6A
	 p0eyMYTT0i2X68bZ+8SMszFwpXeP3Ib0xnCSs1Z9/lirzMnFJQLb+E7L5IWSAescH69K3
	 2zYxqdcQHNECZvm1x54J/kJi1i/BQw+3sPSm/Snp2PDZoUhkeGG1CIM8uQ6becpetPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GPSwoQFc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hoiKrGWc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52F0606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B52F0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GPSwoQFc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hoiKrGWc
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q6Au479447
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:12:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pT9uXfhldQJ5MsalqUJmLIIn
	e1qZcnMCt+mAaM96zsA=; b=GPSwoQFcDff4cjYSqCwHSYwkCPZvemHHg38r4S+y
	mXs4ddDDdaqwEhpb9OOcJwbhJTbVfmE4sMh4fqDuGVy6w4cl8N8JpCwxCOZep2n4
	lHucy4787Zelta/Ey+VUGwSLSdselmUmiwrr/npO8XNXapUN5rx55aVzyptRamf1
	KKkYQQbS/zWC2wlAFyo+FjCy5cTBK1mObtblJCyKwH9SrLIHI5LXViFcg04MuBJk
	KJ5wpH3hrJO1jeS3Jf2MMcUqInk1kwe8EZz6zhYwxi8MmZSfIvYojJARNaQlw0zF
	he8QvHPefh50MbMhgyjtTxOYfVwsac/axuxXz8A/SoSWmg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7haw38-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:12:02 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2005ce21so327243785a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797585122; x=1798189922; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pT9uXfhldQJ5MsalqUJmLIIne1qZcnMCt+mAaM96zsA=;
        b=hoiKrGWcJ9KEj4x6DFv6z1EtjnvJiWYCNtsHbypdcjWJ8oxAmSJWP/COrDIhIqvICV
         RK+wBSNwIaK6lUD113NTMX0RjiyVisj/db0rqDV9xKauir4KjXjQJ7PVI533WD3uuNLu
         828zdTXm4KK1ebX0kNor7qUUf5YuC+40/WWw0+P0vsajff8XJhP/SCVHf1GogjqViuys
         9o3idZoc84WsmHZPHzOxnpKMauAGbDzmbbuTLMstCAvONya0FwRdlvFtn8xsAk0DUIyZ
         bDlVXk/E6mBGH8Iymf6uGGo36hl1WHOwikm2eISztbtwpIp8QbINSO+YqDSC/ZnPUP/f
         v/Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797585122; x=1798189922;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pT9uXfhldQJ5MsalqUJmLIIne1qZcnMCt+mAaM96zsA=;
        b=mHJ7vnYCCXkJDxlPfB/Bjq8WHFPJkUDlCb6IPcxpE155N+37R9ApNuazfzq/T23G4i
         sOkw8oLOhhX8Hs7b2Ss0gejyCPUNdogJWg6Lqqlru9veId/PiBM1D48IWojt7jyybEby
         4l9kw5W+Yl1mkjVr9lpbnWMSYbZQEsqjvKofi1xmpX+OVAtq+mwEJsPFhLrtNvBFPlVz
         pFkCv6Ll6SunsiqQWRWsuXTfynSLWBqe2H7ne/4GjPon0s+89wRxdYDkq48eHPbw9qfs
         mWtYnDEhhkgorlEK4OeJ+Q3ld51lFlHP0cwQd7yymcQpsIqCtiM9/hUsdMl6kQtzju+x
         Apzw==
X-Forwarded-Encrypted: i=1; AL+hErFjTSC+fY9+FqojgwaNlwDCt+8UfwVWJqdA/2FHg3VYRpScJlf7JGY+xrq1ld28QvMOMJPVq++rJOSI5giB@vger.kernel.org
X-Gm-Message-State: AB4q+uH2J6F1u4GPJnsTvBhfkXyOm0DzgrCkSmS/HvL+jWjb5uQLUlxA
	Yxkwa7F9aMtp/3UkaQ4JMAUVpRfhxYr5Eag7thLURRzLRoGT/SfBG2L9I6+YOPeE2yDLVB+DfXO
	MK6Yrs97s2UvmATqXdW4lZMdvuyuoK9XGFOerMbmL1f+1aP6fwvBxUMH38uwDpEKbjxCH
X-Gm-Gg: AZFdTZdElqvta1Zx7MKcgLKKGPCX1FG9UA+M8puNykzIeC+mhMXXJBdqDjQn93sKYtb
	Cq8jlORzUzegVZkJikbv6vUZl2wnqjQCf2tweByMSxp/rA82S3TpBe1c0UpwCy+XgJuzr/q3XEl
	1FXX5J/TVhQl21K2iuKiAsVCYX8kJy/IMy0gwoz/TbHED9fduTN8LGPNp7PH4wug6hQhRkcbECN
	G0PYFI+BMBHwd+xQ0gEX3GrF2pKNkRlYEOamA3ICJ30KZsjz8vu8Es7EtYEdYQy4EdHTYubkS5P
	IcAktleBFY46fj90iHRJKUuuXSW555shLM1z9ysKQtVzzhkydjuKHpQ6q9JIuVxOMoEbJjNfp8T
	wBk2bwN2Rcvmy0AFJIKhKA53JFIu0MS8QUtPHaz4ZY/Se0XzhI34u2v77JR/AkZ2LiuRSwV9mrH
	U=
X-Received: by 2002:a05:620a:a410:20b0:94c:9738:ee21 with SMTP id af79cd13be357-9504e491bd8mr223970985a.72.1797585121856;
        Fri, 18 Dec 2026 01:12:01 -0800 (PST)
X-Received: by 2002:a05:620a:a410:20b0:94c:9738:ee21 with SMTP id af79cd13be357-9504e491bd8mr223968285a.72.1797585121227;
        Fri, 18 Dec 2026 01:12:01 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm347420985e9.2.2026.12.18.01.11.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:12:00 -0800 (PST)
Date: Fri, 18 Dec 2026 11:11:59 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Alexandre Hamamdjian <azkali.limited@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        map220v <map220v300@gmail.com>
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sm8550: add CPU cache sizes
Message-ID: <qrxizemmm47ympbyytmgd7zmc42vdxmex5vk7ghzkwlqwpivuh@qyfa52m5ardc>
References: <20261217-sm8550-cache-v1-0-b658b4ce0dfa@gmail.com>
 <20261217-sm8550-cache-v1-2-b658b4ce0dfa@gmail.com>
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
In-Reply-To: <20261217-sm8550-cache-v1-2-b658b4ce0dfa@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXxqx4HNUDt7OE
 X/ci/ZIacF53dEGJGwzA5bcfAKWikKz+4UxRVOJ2QW7REckKPvLdhYL8L2Pei5GKM02153kvme+
 6zgJ/aXHXtWXab9FGi2HG877tHqG+iwhBJD0jhx/31sl1+KtKDJX1qKHQEuf0QpWw3atfSPAYn8
 2CyPvz8eagDKe7NfssMvo1XssumnVr2npF15Wz2Xuyqtl3curbNqKXGMVcaNXTLuMywga3psRcc
 Kkz/URj3ozqg1O0s93EkRH34jzzDnuYM2M5slS6+ulHSeglwgYHGWlRkATiv420YIj0DqvKRsZL
 CzlQWXuFjCj4g+Z2/dobOLFuDDMQ4LZMJZ9F6iZjcD6uoj4vfDwbF+L3g7suohIjcE3MscDLgB4
 5QrvwbyR98d8mpEOcDvPaQjX9kLGeE3f2hb/GmVD+gbaq/x52D/0K5pqF9EF59tuThtwIjOC1v7
 m5RwfzfaIklI7ixUr5A==
X-Proofpoint-ORIG-GUID: p867yIhUNSNP_D9QB5yOZsj6UQMt9YPH
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24f8e2 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=pGLkceISAAAA:8 a=2DO6t8iE4ZUdWTn9VEIA:9 a=CjuIK1q_8ugA:10 a=B-1tuI_2a6QA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNiBTYWx0ZWRfXyTQe7R70lcjC
 HdPjOwTIlQRkuGlirqm95thoRc0Y3ZC6+GsnJrLN77eH3FLL7w6TZwABoTpLvn/QyZd4OHd2ql9
 D6ROWxK0lXUq+SCkQFOj4umm+iigfrE=
X-Proofpoint-GUID: p867yIhUNSNP_D9QB5yOZsj6UQMt9YPH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180036

On 26-12-17 23:13:57, Alexandre Hamamdjian wrote:
> Add the size, line size and number of sets of the L1, L2 and L3 caches.
> 
> Suggested-by: map220v <map220v300@gmail.com>

Full name needed here.
