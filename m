Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207335;
	b=3KwDSVjJGXCcUx4yW2M7IcjwvkvzB+xSiTJiM/1+PMHLprDYexgkS8RNSOWqPVTb5Pso
	 GL+eR+XSpWHCIevHX6e1nq1906sQQCXlybuRIjMlTS2mgRqpGFqWm7n0SLpYQ96RvK+Tv
	 hU4lOWldcGZJmr+5PRfau9YGM3RO6pHedXmJZQBGfSCKm0rN4pPfdQJTK0F+poV8mpaP2
	 IGTqZWZfCDk2qDd/zyzzieTxPjVZkbq9ZmI5Z6QucuJa0lLKT2wwkhXBnvVod8+qH01vH
	 WVYgGmupTkdAtQJyQRqBZ/CQt55aV5CaElfaySfeNRYERX1eMmf1KIjifD9M2zhayjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207335;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SclgQhYEFAdgkjPl8mU+aO2BlDOL23wmLoYVwIB2IjA=;
	b=CsrSQykxLCbcIhhlmrEaHpYHmxxwMnEWaWVUzNm0oXc0vf19xjfmx7EKvm0r/WKLN6mp
	 cY/uT6q7dQZ/9Dq9dF+ilcQNHUsUjcwBjq8E/DjNgxYaIO9QZSwMpqzJ17boBnTvRT5kO
	 UVSzfFCJnnrQSeEgF2QtZv53fKhgZjr3WqYKbEPJv7HMqNaU7JPw6ZSF7v2u3pI5v6pwS
	 TGuLy0hofSWPO4DKPtuG9XUf1kwmK5t9G80tMeU3qLbSJE2yhgDPELBKUh28X8AS3SP5Y
	 oF80efZ0w2u/sUafwKq31bKRJNAxC6ET+9VQs93paODE9jtwjQ4nUACG60pmYVExJZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kh2CHJ4Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OSq1gyQo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB6A606A680
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB6A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kh2CHJ4Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OSq1gyQo
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p8OO3684751
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:28:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SclgQhYEFAdgkjPl8mU+aO2BlDOL23wmLoYVwIB2IjA=; b=Kh2CHJ4YNZkdMyS0
	yupEEKz3aQcP1PTe9scNC9ljFxAoaXls9yKt8ay+W7cFkO4q+ska9d5gV6JyrGbK
	LwYISOPjIa1Yy034s9pjwNWhYeEZ1iS8SH528wp2TjRF9i+CKYYJg9O+k9TdTKuG
	Iykbm47HsZvEdjY0IuH03mAJTe2/dOZfZKhpqLqE2SS7lCDmxYizeIMMHG133uHt
	XbyHiyb9BlJDpF4gDa95KOO/7Xs2whHfwkyAqY5jOHm3wkrfI8O5uZtbNJ/E8HIC
	QkvxMAY84DGFGg8ztEG9ACMfIOeLTy0hGbLBk7cW4pDnuvRX0Y5a82XlVoR6XCrK
	mEg88Q==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k1b43k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:28:53 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55cbd8c22b1so20816031cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796207333; x=1796812133; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SclgQhYEFAdgkjPl8mU+aO2BlDOL23wmLoYVwIB2IjA=;
        b=OSq1gyQo6DogwQg1fXOl1kYjphdUa7ReVAdJM1oIMDnkVzdI4xT6jTnxWN3fDK2N35
         476O/00ijwz+DRJ09q7Xq1fEivVdHmaJFC/HgMZcGmPkqxhapQ2cU9MoaaisC5l7fp6V
         TAs4JXaeyqcU80A1F6CN/EmQeiF7PtT+WwWjwISMyorTR09pwpSQbaFZHbbNVN8yPmyt
         PGvNLBMQ92Fh5h7sHkHuOUCC8pX7ZD9mh+qzrI5GhOOAs/2ZmRsNkeEr1MgtqNH+57aA
         xCzxP7uaaV12SYtpVd9GfaAsBT8Mji2uwVCWNwykTJgKU58JgRaj5fi19yCmfZYeWXNv
         hbCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207333; x=1796812133;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SclgQhYEFAdgkjPl8mU+aO2BlDOL23wmLoYVwIB2IjA=;
        b=Ccz+1XeaLEfbg91qsJsbzd/PdYbBxqZRymvipv97h9wfXggZRnsNZuRd7HHSL8xwzq
         0rfuRk+1mJahtMgP2beo7ofam/XCgEo3hic2+lxOC0WTqfLdQd8Tx1clacyGwHXybBI+
         9Z3eMeP44efrm3xnvC6UdJkShxEdKgLFj2Kj6m1QoZdsaWaIF71a9GiJI7xA1i1nfRHL
         WnzK3kYoBuJpRqgIR2h7GOZNlTDv8XjPRtgfK88O+IgwNVJ2ouZsH3pBUIITAx9DlLFx
         Rs+mbBo45cm40hqwaUHtyTK2DraZtcj/VPt9rTEkDDcnacYzD/RYOl4I1DLK7q9CzPw6
         kiOw==
X-Gm-Message-State: APuU4Z8V5SeMCAWMpPoave1j+eAe31t8Dajd8KULyjby9z+Ij5H68XXM
	/xBP91ZbCRUI/Fh04NCOV4cGQ9PKGKtiWhhlO+FdQ6c1x3zHjmgY7b1g6sLkUEi2Yei/OiVR6tH
	Wr3kIfaBG462s1oh4VQJKHPprfkR98WT3ngk72J22LO7/IZngK2Yh0hrwA0zAjLPPfXIs
X-Gm-Gg: AZFdTZdHV9kLU/GZPo03vvnwRFSrS6aEWtj2OO8n0aNl0dlIMGe3Nd5EornnRbnk8g2
	EWKDQNbUCuxt5NC41sNJcCj4SzL6MkEClbiyRQRQ7xM96iSthGdqwwc/oGdhgjSjnQQlz9xjoOM
	IC+wr4DYeOLhoEsszFDinow/dn1+r1X/3oy1cRzT1eOwD5KFzJOVhbrxodxjf0hlnMW8JPdppv6
	vKk/vzxxAtEOx8U8BUyT+3mjf1KLWo4QiVJN5AT4z59y34pZ0NbwyBYh1dInda1YVo1d9MDaKT/
	sDCkG468jxS09k/umVHOoZIZeQU0Fbs/A2MOT9CVnDMc4pReLxXZg5MjghjoQhXhfmm0pXwM6Fn
	CMXKt5Q1IyQVqC6z5LxDi4V0t2i+H6OsSgycYSXRX8Bna2x393+1lEsX1Yjp0kvPv8zYImQ==
X-Received: by 2002:a05:622a:7e4b:b0:54b:5752:cd94 with SMTP id d75a77b69052e-55d76a32b2bmr833824171cf.4.1796207333153;
        Wed, 02 Dec 2026 02:28:53 -0800 (PST)
X-Received: by 2002:a05:622a:7e4b:b0:54b:5752:cd94 with SMTP id d75a77b69052e-55d76a32b2bmr833823801cf.4.1796207332685;
        Wed, 02 Dec 2026 02:28:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aea6e29sm1308369966b.43.2026.12.02.02.28.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:28:51 -0800 (PST)
Message-ID: <cc473e12-4f30-4e21-bcc4-60b45091da83@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 11:28:49 +0100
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
Subject: Re: [PATCH v3 1/2] arm64: dts: qcom: maili-mtp: Add WCN7850 WLAN
 support
To: Yijie Yang <yijie.yang@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261201-wlan-bt-v3-0-c09de113daa1@oss.qualcomm.com>
 <20261201-wlan-bt-v3-1-c09de113daa1@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-wlan-bt-v3-1-c09de113daa1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 0hPUVc9nyTxpvC_HqxS-h7aCrNu_JZOM
X-Proofpoint-ORIG-GUID: 0hPUVc9nyTxpvC_HqxS-h7aCrNu_JZOM
X-Authority-Analysis: v=2.4 cv=F5DC5ahN c=1 sm=1 tr=0 ts=6b0ff2e5 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=JxF234pLuUvkpsfm4UYA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfXxRJDBg6TidVP
 2M4N6P2Vxb3XEih5KcGCcXKQlWigDJFbXj9UeDdLw/XiaxOw6DrgQotWxkLQJQGB4Ixs2sanFYl
 mnySMntQj17Sj9m5gqdqgKn4Qy15OTQ7aBDzhB7rzPBdp2hAr4aksEOUffIrfSPt0MRykX3Wu+d
 0oPv7lnNwJ18bPwJucc1BAg79h8xbJmNRHh39RHgSBnPlIcjOQC6U3oD1xn1ZvHCxmuRQ3YlGs2
 EDJVs+hiQYSTSP81X+8kbQ+7ckMfliO7Ftzde1SvpWqpLOAh5aSvM/6CbavkwkZ5POYwAxtBMvT
 tsRI1HbfCxGa3N2ddFhUSIMd8Vu0NpEuea/CSXOByVWzZN5e1c1ASptgvEKhPvs31fSnOhSnAPE
 wtu95grLY+cyrQdQDttgcnxVbkRxC2bjR0+gyXjzrYFhTk526GPMAGKYdNiAYowWFAsXd4/njBt
 lhXBcsV3V1+EEFF8CNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MSBTYWx0ZWRfXwi3wvH+c/pMP
 uJ4wwOTBSZ5uPvE2VWcTb+fGY96wlYp0nlWXrnReDTzhREBl3kd4V7DHJbsw84Kw8mVueCD2Li6
 /HH7HHc8ImQYUqKylcjeBvEzW/8Cf5I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0
 phishscore=0 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020041

On 12/1/26 7:04 AM, Yijie Yang wrote:
> Enable WCN785x Wi-Fi on Maili MTP board.
> 
> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
