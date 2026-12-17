Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500097;
	b=gQZbDTb7NST1u4bNOPmdAmhjfZ5LuN01U9yQ15cvwp4uafOMlvmHKRVXMLB9PwE5blDx
	 xZXOzYQB8YQ3lzLvOuKqTJgn/wyPoxO5u2zhuJ4glPlPlp68nI+j0DxsWXGoC15O0BN81
	 mciUczNCOw8y5ENdR5SPQqiVUgzBUGaWwELTtLyb+l/JeA2oboF54p/cbu1lXhKkeyQAr
	 UITkLEQIrp2nzCQcDcu07S0KE2Iw5YlKDSbLkeP7qBLgQwpeS84k++bUxuPQ5FtajYI86
	 N8eqtjd/PRTMd7hefwgEEDhjtDyy4qkL184GlDuqDUWxDAXGpmBdSbSFpNkgeNotDIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ibLl14nDq0sh9DYejhQl2Bbe4XsW6sO97FzXo1VLIn4=;
	b=ipsE1ItlqYdcnLvREtyvWGUWwqMPpCcSlSz/C2kfo7zqbxiIHKB4x9uZivYqys8Wr8zx
	 fYnnObsl3ikp2GqRZntsJ+YclNwJYse2frdglteUxtYrdJd4NBRVGMl+KeSL++t3bqPcj
	 8f/+PzFiwgmUrZu/tPXriMCljWGZP6bhlmV4EO4KBwVSA3xtDUKyxL2dEX6LiD5+TwEU4
	 GdTiXSctyVwK7H5l233NVTGpsbUBxwVhUGNKz7M/2JLCoZUKQzB5rlNMUL+37tRj0J/Vz
	 itzFwfTwmi4NeDvkdkv7EbcAq9SU9lNyE38LaI806Vnjk3dDxCkRxhcoVZaaA5Iz1cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXOrbKmu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M3tEH3Gk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C3D606A339
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C3D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXOrbKmu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M3tEH3Gk
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bvYN2395333
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:34:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ibLl14nDq0sh9DYejhQl2Bbe4XsW6sO97FzXo1VLIn4=; b=FXOrbKmuWK/pYFUm
	Pv+AdIhpEkLlDOlZFNetLT/3OEo6RQwTuI+yhC/tSQgoxNRSgEx/I7zSh+MSARnG
	/NgFAchdjcrNE1NTn3X4vGnKhvQd5DF9eOjTK2pz9RRNVLiV8fssH36/SabTBmpK
	+adUeiMvWcAAiGEr18osWSEZpWuJIfwbsokc8M20rlFYlSSr7AxMza2pUPd4Y9e2
	hIeKscrsR0V5eSscTidiHqr5eQkC9c42rclkma3RDUQSSACxheH+VBQGW8r3/hOi
	5m/JJt5/fnxlsoVqjvXxh1bcoVgoZ6d7+ZnuE0F1jDpI9+WX3XgvnXFQg19QUi7f
	cI3zzA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkkm0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:34:55 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso1242371cf.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500095; x=1798104895; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ibLl14nDq0sh9DYejhQl2Bbe4XsW6sO97FzXo1VLIn4=;
        b=M3tEH3Gk528Pjx4F3HrjlttYgqsEuNPgoR8dd3vg43MjBLt6yYpzQHg67J3WPeeUjH
         gWcprFgnM2Bnpy5aXEkRaSNrDNj3O9/uuiiILmR6S0Ru4TBLtMWWFUDel4RW+Gre6qYm
         YQoc7cF3Arj7YfoD0uA+MnhL12kOgylKvwM88Ag+FJNIhh6glj8Vf++b20lm5ntAEWP7
         VrhvFTh1uq33QPanFNrlUfKkuF7Bnnc8UpAxPZcBKB0FeMUBSWWn8+MW3Ha75aw9X8d2
         HDFtO/SBptRdIMkIR1YGm+Az7X5CZ5N/AsHvK3Z5Al/riy16kBnuBM6xJ9ui48UD+aHE
         3WlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500095; x=1798104895;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ibLl14nDq0sh9DYejhQl2Bbe4XsW6sO97FzXo1VLIn4=;
        b=PLFZK29lr5cm+jIjYLlyroqATonClTXw2lW1dbxDRZkey0A7ZRdudRjIxJDISVQ0MF
         JnQQ0uiQZodE29WQgsOm/CuGG6c5/TXYe3z+2pM8ktD9gyUdzCPeRzWeX1Ciy2yNUtDP
         eI2z+YBPYsWK5aDnq5HGTt1O1fx3neDKXdzQFVRe7SGVCevGUxn+0193pPJc6yEScy3E
         TYWrfCQj96D1XUBl4wJRijj/wtjOF4p7kFkQW9JsQaNY3hlWFB1QdD4fLt3gKimZGgBG
         K0MhH4+ZNOKqD9FspO+QxAkJvoOKdW9jdvKRBIs/E+qFQQ/aeJZO3uituxzE/UqRtDxo
         5K8w==
X-Forwarded-Encrypted: i=1; AL+hErFAUPbgt6xkWAceEEdWWZb0hSjxxFTXY527t8J/6CSkLduyelJ9AkL3+340BlBmsCH3kIr4OVWIQz0W3xy6@vger.kernel.org
X-Gm-Message-State: AB4q+uElFCzVZzn1vYMp8QHrMVUM+yscPep/vG+JH3czSZy15pDpfAW0
	M5+QhCsB0aopm/jeJPjpq3UalxkXDUKXIdOlngIfHls2/rmSR7K9Epujf7bT0LK6l15YiYADcjH
	xDfHlvlc26Am4A6jeZQiiX/CY57hYkQY3x0BW45AnDgEDRJG8IaYam6Sdry8mIv1SOjlBvTpOJD
	dk
X-Gm-Gg: AZFdTZfL1KFEwY7iWKgbkD4rmMJpYbnPAfEkX7kjsHTHVwIMElcgs4Dv7v07MLxdmo/
	x0b33a5fs8fpYZMvYnsOCYQBhAOb7NHmfztyHo+4cAbnTPPrYUFoYEpyew+9J2ShbQa4shzzmwy
	66hCWfYBvbBQAEJPpCnPG0ecjSZbVIP+rrPOdaxwLe8KKFIYrFKgX+++bhcTSET32U7+50iMLSX
	BJHjlsL/OeWdvcARWzRCQgUt8D6BuMhODU3CGhq/KkpgHGEQ9YVXeol3W6e36jGVwwu9sEhhA8Q
	8mg9BV4v1vbkNPgr6JrIPokazh8Gih4E8XC1xiAYlR11f20yxTPBqe9JpjuHS6mWSty1s2w3YB6
	q629saueT8PXfrktxwUuemRYrxZGQuOthKqqeJpIDj1YTCcQinMexPPBnEAxfBaoPWoRkwNUo+o
	5bswmXMQ==
X-Received: by 2002:a05:622a:8595:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-56050a87729mr19587741cf.5.1797500094886;
        Thu, 17 Dec 2026 01:34:54 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-56050a87729mr19587431cf.5.1797500094396;
        Thu, 17 Dec 2026 01:34:54 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f17920sm154081966b.84.2026.12.17.01.34.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:34:53 -0800 (PST)
Message-ID: <93b2dded-7ca9-4b38-a242-97dbe1d26e8a@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:34:50 +0100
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
Subject: Re: [PATCH v5 0/3] media: iris: Add support for mahua platform
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-mahua_iris_enable-v5-0-524f89fa4c91@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: -UvNflUnZ3Q-AxN-8GS97gTgAJh7q-k5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX4rPLQLvzdk6Y
 EtoD0EBmjObv4qhC2PpHSGHB3l5H/sqvoajTnc4LGfibRw15LXdlRCs/OivQFv4938B1JnVXFjf
 9xWXQKCSX77/XF3Dtl+O2HGibbkJO6U=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23acbf cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=zsi_aElMClTMOsyu0mcA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX624QxE4WsAQB
 QbPkG+WMUlf/4XLpyLt4x+twrFJieY1rIdatGdfmz2OagLTs4lBUFhwLKLyktfVgTh+M0KPwlrl
 uPpB03oq3ZKBb0Y3ATj3hvDOcS1Pvsq+h26kHWhDlpTsRSFr5a9KXhmAQaL5rX1qzQr6JRpCBxN
 dhJ6gM9LSCKECzoGGGXn3jh8WURT1//bStzLwnperKmvBxZ2vjgCrpPWvyP2cC/HlaVmiKdSvxM
 A45+D2z/DnR8rzPIPJXKCh04QhETuWCAQomedpCIw1xQMU/ShdgGrNa7koMa1DieqG1u6oY3Jtw
 zXx8Ly5gCPhe+HVA9nqQmUKsCWSB4TM2aWwa+jiz5QLzwXbFZUr0zGObt3mBr4DNU/VueODZd69
 sJXW+Z9tfygH3JxTOv8BWjrQ5hrMBjgOB9J+3xylpEi7n+z+INsyFlL4F+H94ZNV5ytyoNCWHjd
 3QpQMo6xSrgKMhzB/LQ==
X-Proofpoint-ORIG-GUID: -UvNflUnZ3Q-AxN-8GS97gTgAJh7q-k5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170037

On 12/16/26 8:15 PM, Deepa Guthyappa Madivalara wrote:
> Mahua is a derivative of glymur video accelerator with single core.
> This series introduces qcom,mahua-iris video driver support.
> 
> This series depends on the Glymur Iris enablement series:
> https://lore.kernel.org/linux-media/20260917-glymur-v11-0-e0c8bc914742@oss.qualcomm.com/
> 
> In particular, the qcom,glymur-iris compatible and the corresponding
> Iris driver is introduced by the prerequisite Glymur series. Therefore,
> this Mahua series must be applied on top of the Glymur series.

As I told you the last time you sent this, we can't do anything
with this submission for the forseeable future.

Please resend once that is cleared.

Konrad
