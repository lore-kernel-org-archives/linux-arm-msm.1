Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052890;
	b=b9+NqHyOBXx2lun9HkXCgF/kKq7LTc8TJ41A/TQY95ZF1nX06JgG6xK1+9mNHFDWb5Pn
	 DQuIBEJHGuSFsMIspS8i4HjFzIoIOVhalV3Y3QlITO5+q+UHJZwifjbG+E6aPIfgZA7dO
	 w8qLOrVqtZx3KHUySAwsqafaBWOwuF4AYBnPeKkPf2FYNG0vqmdCcvxMNmZoKel2/G6ra
	 nQ5dpIC0y/KiFydu3Z22/huUYVIL8WUAJXUDhgtz3VmjEk7dRN9+ssuZDSTXq/vj9VgkV
	 xH1mM4dXTNRK3hLaf4Y5WZBUCHGFRhRBVlsJ/vfh6UltkZG+BleciBVRWJcByAlF/gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SwdogMFHgQAicvM6JbZaXfXpEevNckOA/eC4I5nJjss=;
	b=M6zpTEBsOlsrS/4LhkMauu7quKqGtFVecTww98CwT9Yin3ePigNyYfO0bVZm+38cH/x4
	 V5JcXWJVfuQs6c9lOu8BkOnrDFlwuZGsYnjfOneRr35JOWp053dRi0VYIynZf2dPq9mjI
	 g77LSY4o0ZM6SUPEfMhUpWfb8raGmi+XfENjR0e9DautDKcMoc8kwCc5KBw54itWjq5Gf
	 GX9WfoVrcILV3ihL9yWHgm+EBs+JIjp/KI54y7v9CCQX2/gHNA7ap3zh+z3lAM4I9QrNF
	 VRwjBOSzF7WoT0FGZTbK3S0rU8ozS+M17NQThXUzGYkJJom3NvzQEkxqrdZKjE3VCGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqlbyE4q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KB3DQJj2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8063606A33E
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:34:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8063606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BqlbyE4q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KB3DQJj2
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8Dbm2857725
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:34:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SwdogMFHgQAicvM6JbZaXfXpEevNckOA/eC4I5nJjss=; b=BqlbyE4qbysVpae1
	odxEc3Y+DxzjkPTYThY8sUJyDRbJ8cWBvGo53NFtlRAU4j2Ia34KNz2igxzXN2FV
	MMGhOpQYYGzgz+bIbhbFbjxOtxBW7+oKVqRfwmPh8EzEQQ+h678Peoj/dJ1aFqCN
	p4no1VClOxeU5pSANF0WkMzOUbVBicxocWOXDgphpc3TT4PfuT6yEqP+ukT3mRZU
	0ksow6fX+kcipboM6AIuBWJUWvTymV+aw954P3oYFwkA0BLn+OcWMPnK13S3Oaww
	BoUc6hhnRICeVIiMf2hgc28opN7OgZ51S3THh2JrHgy+cQHASlQtinwv0UukA4v0
	9vqEIw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0sgp1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:34:48 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-375bac6bd21so10256975eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:34:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796052888; x=1796657688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SwdogMFHgQAicvM6JbZaXfXpEevNckOA/eC4I5nJjss=;
        b=KB3DQJj2eAg88woHmn2a/XgIqDfxumCHbryKBZLzjLVxCiTo5ayEnXjMsthzGIP45W
         p8nLfrhoCrGiCUOg1fjmDEFdIcTbDxMUIv28Is/P+I9yJGE+IOhww/U3h5rp723Tz0B8
         xCAgGgDzuwTemX/XGhtLkz5tVu0stx4A5WSEwxKjFZdfmiYEN8eSvvuGN3sop4MKbMZ3
         2puTzqBPF5S1Api2bP57VnxIic6VJe2pcyPQ+jB4s2c+tmnmbJCf/iexPNvbj/LQC4a9
         E2b40rn7kYZwIaImb7KglMJjJ8/fKuIFjtcHTiEfeVHHaMcX8c14dMmmCXY4iJOxjQM3
         h+MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052888; x=1796657688;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SwdogMFHgQAicvM6JbZaXfXpEevNckOA/eC4I5nJjss=;
        b=SFhgH7fU70vzwo0gVck0I7psarZL6aHqHuhwV2PgphKs3UcQvNmCA2KIXRwG8EphGi
         Jimd89hgqD8o1SUoPKN8KsjcVDLYoy3p4Z56VwBrw7Dl+GIW2xdGJ34f10ptOifUAcD0
         nGL5PmZkGkiXR8YgK9LRdjyc0mnybYugFjRbo4kquho10e3mt+gzNhfs/zCBCxovdEso
         7yTORPAQe89F3s7uba36VlC4kB+7EgjjPkJZ1S6Z64qT/bgdALVKPmZTZ0/b22vQ5vzi
         ikL8ygBgTyzvuoWxGuZQwZ84XmfOU40XYRsNdbqRmrVOCipXpEbR7io+QL6o8urRX759
         c71w==
X-Forwarded-Encrypted: i=1; AL+hErH/wkWn3tMDI4ApBP+P5N6G+C9d0g0jawMFsXpe15JLoCbS3qfCfDsnvkFbMazjuC/zvO3/0I6OLQbqjeFn@vger.kernel.org
X-Gm-Message-State: APuU4Z/WWapBUbzQGbdqp4fQe1ouLw9duOwbUxTMrYl3VqwopeiAfi48
	snVTpq5tLL4hkYlw9R4Hs3CedsX5UwBQBrf0gPo8HLuC5P/6d2JCb1IkG8Q4kEveXbhLEChYWE2
	9fBJgC2FEqxX3daO68CP2t24Mmqb5rm7ohgKOjvVmKFR5jZfBfRqJtJFZ12vCYIZ9stVb
X-Gm-Gg: AZFdTZeE53OCUDbL3ZQSsXo8kZqD4AiSG71T3Xt3Gx1rzimz1v/mLIMbj8vwUSUVWyW
	V9lrPumlyZ9NDsJBuf6hf4lIiH2RDlTMhDlPoVfb4gOiALRxUeOc+muCf6+l1j4DdSGA5ditq4c
	2kLlAi1UqXyv32QxwukoLTIF3uDrmDzTFjmyTSBjpyDaIf0N/kjRgvqYAt1cuSFVc6xOThpumfs
	CJ6Tu4gCgx4yAD1/sjxP1UE8W8mmEz7W81uivNe7i/jNPpnTIlyRRbuCV+gDZziT2tzehnJB6YU
	RNds8al4QJgLYZSQmoFKAWV/X0EcpTJ05TBCFj77kHBTWMesIvyrwilOQrx9gR6EHWwFCIqMlo9
	4SVgZNKiQ23thvoCl7HSb/1AuuauTZKT/ycEh1RiQqKteqG4Jc9fC14KHRFW+biS+Sg==
X-Received: by 2002:a05:7301:b8c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-384b3986ef2mr37611881eec.6.1796052887885;
        Mon, 30 Nov 2026 07:34:47 -0800 (PST)
X-Received: by 2002:a05:7301:b8c:b0:36a:2f6c:490e with SMTP id 5a478bee46e88-384b3986ef2mr37611844eec.6.1796052887402;
        Mon, 30 Nov 2026 07:34:47 -0800 (PST)
Received: from localhost ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386992b404bsm84900184eec.1.2026.11.30.07.34.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:34:47 -0800 (PST)
From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: andersson@kernel.org, abelvesa@kernel.org, sboyd@kernel.org,
        bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org,
        srinivas.kandagatla@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, prasad.kumpatla@oss.qualcomm.com
Subject: Re: [PATCH v14 2/2] clk: qcom: Add LPASS VA CSR heartbeat pulse clock
Date: Mon, 30 Nov 2026 21:04:41 +0530
Message-Id: <20261130153441.3162255-2-sarath.ganapathiraju@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <627410e4-e674-4ea2-bccb-e1842f71fbe6@kernel.org>
References: <20261120-master-v14-0-112cfd63438d@oss.qualcomm.com> <20261120-master-v14-2-112cfd63438d@oss.qualcomm.com> <627410e4-e674-4ea2-bccb-e1842f71fbe6@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 4umajRWIzDNDjNZU5b4hBostRbARn058
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX+YcAwMwbU0d5
 6DE65TRkaXn599bF241Ci3vtIpCMh1sV4gZauB/eUXPPcMHseX7D+RgNrjLHmftufsz4QnYaNCM
 31cNjop6MRpWr/feDlxUyrR1h5wlyYk=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d9798 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=_B38b-hU2ZEkF8qWUPsA:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX1SpkA9T75msj
 9CvFaEUYxxe2xdspplIr/RET6I2WWBqkbiutiFTXDpQvjWg4wyI6KSRkwoHO0IJndyZfdqnVTQd
 qD9ssu5nMm/Cf4nI3XGZHjkSHYIEk85DqOM46wGmLIGx0r0iRsZXKFGMY7gFAREyjocGJWSUU30
 G7fzN5FgZpdEYFW5e5y3VRYP6FHvAC4l4LTOg4J04N2CMT+UwxPKJYHJklsqi1ypQDmFZ/GPsvr
 iw83rIRFQ+FZg0KlJA1kIn7yhGWW+iR/nmCwV1nsImQI3h3y9kQAonRC/oyIg9MPopE1Goe06yW
 p1O+JiHY8obtyEqANuyY5q4MnbnKvVxexws7hraJSChicLTO42wx2KpT7zGul9ETJ6k4J3Eib1y
 9qLFxbj+ibu3GZ/GcUrYzGpe+DXAioDEGX95ktTPFfHs71a/oHHfuG1H1MC78NLsiO+wSyQaVCz
 dhVpRV+ZkDCw4lORmxg==
X-Proofpoint-ORIG-GUID: 4umajRWIzDNDjNZU5b4hBostRbARn058
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300061

On Fri, Nov 20, 2026 at 09:58:51AM +0100, Krzysztof Kozlowski wrote:
> So entire patch will need one more revision because of triviality in the
> binding... why not making applying tags correctly :/

Agreed. I will drop the incorrectly applied Prasad tags from both
patches in the next revision. There are no code changes.

Thanks,
Sarath
