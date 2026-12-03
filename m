Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309424;
	b=cEc/llJlfg3b5O0Sl1bWihyiUUDVDG2pvSXdvy6vlA/qzMgCEocMdOvAHdPTtkTyVikn
	 d7R5mz4jaJztTqt1ICuC1DQk9cAbhRAcCagxEqMwR+KZPHIxtgSswqOlw2UYn79Y5LHP0
	 U5lbsvCR6G9iaWVrLYRzoReRLgFL7clIexwLVBN9boxFKefVmhvciaMHfpdwMU+GWJn7/
	 2KNw6Lk1Eg8PpPYX0yjga5bnn72GVr+yMGilxK4/ZvptWBSU3CUDPwu2T10udj8zjM2/k
	 5yKRkSL48pbjmi+M4srW+Mn/xu6nMDEA3IWFr/KppFuv39iKfx7LZl4ZpqLW3lA1E8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309424;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7MCTlJ4gnW6mTE2vkhovlgFwDPnaE9yXJK6BOpICo1I=;
	b=hab8NKdPoGWZr4HuYprlNivj6cTQUwJPN5+C5wYnIMKK7gtS6iq6Q25gCNoueoEWq958
	 0aLzriMJrxpatXegRIw3SvruGNCNqTdis1ITu+WHNDt3x9dr1N1DOjYEXl1XGE7k0BpCK
	 YR+S9Q16429vTll5i94oMw/ptykMN75ny3vbtml3swNZcwzoh4Rls+J6UaYeSv2aH1/Bk
	 MYcO1mj00KxfXbHvRB4h+fTcNfxv42RmQe5MoOgCiH4Kn6dD3V+cRWsT199jVWXSGbQVD
	 JOgYBjMM25U2ilWOKes1QUj/KZdRsT+D7ZZD5AKirK0JbHBgEsbvoE2d+FJC/eV0X1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROZfC2Nv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iazWbq8V;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21A03606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 14:50:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21A03606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROZfC2Nv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iazWbq8V
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EYSZn2460767
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 14:50:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=7MCTlJ4gnW6mTE2vkhovlgFw
	DPnaE9yXJK6BOpICo1I=; b=ROZfC2Nvcu6ifIwQANKe7eO2q/82j1meAXeNgH3S
	6TGA2uCGjg3tNrwKBBPuUg05e50C+atgsFW1P7sYCUQNAOCQyQ/pdhKyr/7qkBiU
	dRYKiUND5MRLFWPQD2JO99U3wYpgCvkl6dOKbb4A2S7IHcZViEuFCneibNli05+g
	vMsiM8mjSn2j/0yqss6JYhXl6V7LFSbpBIOFORASk9M4i2cjdW6qqaUmAJkwjvOZ
	//EJImbNx4wUpSn/3+sV0m3OFlV07GUggqrAyLXiV5JwyohO1kY8ODp9IzKzXDVv
	i9j7yuecflO66WSIBAZzkh7depP73zFHjadXpzmGIYlybw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3f29ynn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 14:50:23 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-946038e22f5so1774296585a.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 06:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796309422; x=1796914222; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7MCTlJ4gnW6mTE2vkhovlgFwDPnaE9yXJK6BOpICo1I=;
        b=iazWbq8VPcHnnf4cmKono30rWL5grKPV6QS9RgH+jUU6tYgZ1d/0Nciv3oxqVZYvwJ
         07JAtl5SRSmBeBnlMbg+x/64xXjU+O/iOi1lpJsI+pcLT1D7syeEmqmREaE5VJrGcDn7
         kVPnblVwxQKm1mTuuqU/MddEe3ddzv5ldLOWjrz212FkT1pqhX5Jj7+81QcpdqtkK0m3
         3BlwGGuU3eLU6TEz607ol/mXZi/3/BUuX0RIPF1DoPc/ErVcGsWVyyHZjkU+sVeRj9Wq
         LKPgaWMYhx4Wml6zdlT+bb6/BjxrVM1koLX+gcuaERARszElkLfPPQG/M8Xmj/IqKw6Z
         j53A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309422; x=1796914222;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7MCTlJ4gnW6mTE2vkhovlgFwDPnaE9yXJK6BOpICo1I=;
        b=M9uo6LbyST0FH9UXpmv1bvIaU+YiPhmf4xJ5DK+tS0WM7I8QDR5TUk1J55+cgVzd1a
         0KPfaiXnsJItTlCGE3MfJD92wAPbnlERLkjrkuXnWOOx144XpJ4M1rg2MtsJPDA7x245
         +uX9tgU2f8aV+kAHA40wJP4kLJorXVXpfVRKXvBy7BiXU009zzB3t82Ve1MPfT9Klfl0
         i2kJyqZdPhuav4skpLAhMgAfMVxBuJNPKXs5peRbGnhdlMGv8ZoZqKh/Z4hFBNmnhhCW
         LVQ0BGM5oVIk6NjDGJrSJPUKsUIpp9cGBP9O8dE5DhJFUCUdo7yVgOvt9Wip3KZ7j45S
         T7WQ==
X-Forwarded-Encrypted: i=1; AL+hErGk5ysiE60sy569AorjORX60d/iYkRkAZC5+olSNZ7/jWcVZSV+fdxhgNFQC0FRrfrO+MwOC1cMLvxlxUpd@vger.kernel.org
X-Gm-Message-State: APuU4Z9wefXbpsqYBRg9FWmUo5RykQN3pcK7i/bFE+zo0xNg6lfR6zG8
	zgGQ8qZkbTKmVV3zGTHBNmnPhm8F9xoSN0NO6i5RMHO9OG6LVNZdbjoDjJfc9/Vl3V4nerJb8cU
	gxrf91/B1lLtjAJ247H1Qo/EElpbTGMrdtshvC9Bw5KPppswhLiei+MW0f1xASURrbYeY
X-Gm-Gg: AZFdTZdJsNkUT4uvLPda7QEjF6YxRw3TqhJPQBZIo7n9QSk7MvDMLBhPtWQPzWbNicR
	cnsAT5scH76l4XU0D5CDc6u8upMQ5yMg3soO4AE2YFFxJelCLi7EpttaiFqFGdRZy1LGRmVogPI
	6jrhM5Ps6RHsyNsAkarpeGbH/EwUPx0v8pqagaPcyvdtdg1lNzHyFUfMUU+1rlIoCiof7jdHuU3
	wSr1vBnka0Ou+dcDkFv2OEX0MTSLmJLINulSM3S04NmQhAOBBAmV3KB/hwWK8qMMLukWAwz+6ma
	ZsgOBI9i463l0UFfqCMlIaXvtHZqGPfWly99JJZ1PqzGw5WwxKCwPDbs0MZMG8GGoVxz7OTraAw
	WtIG6kuZoM0SBG2/diMGm4+nSIO6Juy+ESdV8m7WJ635MJu6v07jjHGWEce+B8ms=
X-Received: by 2002:a05:620a:4589:b0:94a:73ca:671f with SMTP id af79cd13be357-94a73caa7femr327799085a.38.1796309422078;
        Thu, 03 Dec 2026 06:50:22 -0800 (PST)
X-Received: by 2002:a05:620a:4589:b0:94a:73ca:671f with SMTP id af79cd13be357-94a73caa7femr327794485a.38.1796309421505;
        Thu, 03 Dec 2026 06:50:21 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00704ebsm83121765e9.13.2026.12.03.06.50.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:50:20 -0800 (PST)
Date: Thu, 3 Dec 2026 16:50:19 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Subject: Re: [PATCH 4/6] clk: qcom: add the TCSR Clock Controller for Seca
Message-ID: <k2oitcreotncfitecb5i2mt6tr7obvigu4scolrrhbpwszd5mh@xyaftnbc3mni>
References: <20261127-seca-clocks-v1-0-1781298e658b@oss.qualcomm.com>
 <20261127-seca-clocks-v1-4-1781298e658b@oss.qualcomm.com>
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
In-Reply-To: <20261127-seca-clocks-v1-4-1781298e658b@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfXyYfmsXoRD5My
 0ogLk4nEpf7bFW5CffNaOABqrMNc8c3YiN/haxVOBfgOGcFrmBAm6kyH5Og+3EAy26N4Zz2E270
 WQ4joEfikDOTCLJo8t3DVPx1Pjnrhbj42sTcStyiTO2k12WIpOGTJQpee/+27qmfHLjShGPWzVs
 DBLX5zS3XXvhYcQqdatiUs9UxVhcuIJK5LS4DQrJHG8p5P73FUncXaK1IRxclKl1bw2R5D8JJSe
 zPbQXr3nU8Qha6S7CYJNdCmayB0seCue5bY+mUA15jQMc+v3TI/viLUfdy+qQvTxMRO2mVXuWMf
 uaquOu0u36LmNq8FS4/RJfSCwEn+GNjoz45/yeQkAHQDcxF6kJeFyrhCpkrKLsb1yI8X8h6izKL
 3/IG5U3loEGcIYgrDaS59GrCem2dfS0Rw7Dmq8u9243K7/NXPam350C+EhB+g+i/Ke+08wXuoql
 sNhsrhDdjV7rHGumfLw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX+bAr6wDvgMmM
 EzoJZN/n4iHl9vSv+qXyWnwsjCKxl7a4/2GZGuYzjSTc5TZ2PqW+7oU5jsuDTZUT5u+5/J457zd
 G+4wzHRADPs+qDiiFxv1u4B7cFEPh18=
X-Proofpoint-ORIG-GUID: NDpej3NfnYNBiAoRr_qJzDw5MlpQ8KK1
X-Proofpoint-GUID: NDpej3NfnYNBiAoRr_qJzDw5MlpQ8KK1
X-Authority-Analysis: v=2.4 cv=QYPzLcbv c=1 sm=1 tr=0 ts=6b1181af cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=3wNm4r6N62S4i1lhR1kA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 phishscore=0 clxscore=1015
 impostorscore=0 malwarescore=0 adultscore=0 bulkscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030057

On 26-11-27 12:41:33, Bartosz Golaszewski wrote:
> Add the driver for the Top Control and Status Register Clock Controller
> on the Qualcomm Seca SoC.
> 
> Co-developed-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Tyler Baker <tyler.baker@oss.qualcomm.com>
> Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
