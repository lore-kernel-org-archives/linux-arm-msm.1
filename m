Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032291;
	b=5naJatKXc6LNDHRWEJizvha8V+jAzf39MZSbqJw1cSpEztF9GVBwJSukIRQ0+zYaZC4H
	 d9Uvrkpr1mkB+c9r+UODSEl1OLfkIdkhgzJn/j2U2aCYzCemx7IVw/gJkM/4Yv/D3Jso8
	 TRyxh0Rrtw26KBLErtrAk2ZhHmDe5yEvAewcEWYTR0VIwKGtFcHRDiSzacjPQxpncoJxF
	 8xo8NWt5k9epyktv7or/6LrD3pHSyhQNkUTdBqB41GNykDpjzlOp5ifgra4xyGEfT2ABB
	 eK8JglUKlyaY5t/wYGsG6wOtkKtP6gYL7FH2KKZxHZ7xp4G0H4EDlwyCuMsJwlXSQ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032291;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=;
	b=0HX/8OMpY0KNnldET6exgIXworD+54nlSqNQQkmRTjIRIfbQHIpKsxb4IvJ++BuxzQmf
	 JBMmvupY+vD75Z7drcTcNTP/q2RIrYwefeld/MdDg2l5RwFEnVMigkCWFUQbPQfJRYZqh
	 vfN6rXoXeMAmSPZLUFWZ17q5goe7jVP6jhGTgf/w77iJ3FzHhBeWZ2myUVR++w0p1XCzU
	 52BHtOwFC6v/YsswdGXU0Q2A1iOyQeb+22LtekiJMqhw3B+D6m5R86nbOcG/4BEi5Tek4
	 hf/jmnepTtODVd79WrQmgwpp41cUUUwA6H/v4VaWiHzVu6a+2bqlcOxSoZQckgenUpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kTlXfqAD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hrX6z/Hx";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BBF9606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BBF9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kTlXfqAD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hrX6z/Hx
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V6ax1866210
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=; b=kTlXfqADwrSy422J
	Nj8xDugsIBXkkC6LIAiVqm4hqK61cbiDrF6Vhr0A0LR3d+oqOQOZFTC2JxhpZDzX
	IKFcjCfs46EXUNPjz/OoW0MyLgcVeJ4u8CQpqTWz0jMRsARaSK625pH+5FTROK+F
	JV5cCO3/zLqHdMfvvhh8sdO/xrzlSf+j/ouXP1u8oEBSjBpyF2cgOyOUVf1TgDVV
	d9p2Irt+6PlzMAHhYeL3r5OUCdvd8aLEACkvRY0KcbzL2zzGs3v2XJ5Q75UDK9BS
	JGVa+i2wJ1XZukVRPIJF4LAnmwLMAbIPLm9f3AhXolzdCrmwAYNNPbhJoz4mm43S
	mWN83g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7dqnj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:51:30 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc507006bso10155681cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032290; x=1796637090; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=;
        b=hrX6z/HxGk3OHChEPgQWd7Mhzt6iPHH6PFNlEBKDZjNYajHfTlsfAAhiVsBurprhWy
         djYPAkdwv/TPIlls+FwwIKXnhi6I7MCEMrWH2DLPAvsLWJL8dV/QjdRy5473HSFKmD4Y
         CIGl8ZoVVGTN8xsrhnWIyTTUt8Cvie2Ae74UwzEl8QrmRxwxgddnh+x+fo6zgWgFAEvP
         o/vCQewqfROndqWo2kl4FBld3jC1YpZ/XyTIgSK2DghL6nO/gc4OPJov9tjaGeWMQSJk
         BoKiByNKp7n0jd2V3AFHwmZdi8L+Tu5+PKlv3CdyhKSQi00tUi61YmSsV2EPWUaMpw3F
         VpEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032290; x=1796637090;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QrKa6FRAOSjaXlpN6TZaB2sDbWmDLec/kFs6M7rjdbQ=;
        b=so5h/L3WQcRsd+ev8we/nqw8ITt0RaLrjocs/cEVsvOLR/GJqkhp2Ek0d6O+XJMDcG
         YkWgb2P7OiX9TPNPy9Jrnbwu/FLxUxYHzNu19DCOqUBiI7e3GFV95ZB8ndXztAEmP47e
         wOzZhMHZQoGp7csClDR+5dCkHjUmcgm0Ua0RGxfatgm9mJN3Iy5K7BTzwUKgvBTVGu7X
         WW7LDLXa4/i+b8SIqc3OGMFqVP2OWRAhJR+/6QxNy5aZy72aWN/AJBPqn521k3O9eUCr
         f0OwcmGH9nFH0S8EyuEuoskaJWyL5YwcRwFF/Iv/G+wWW7ZguiQa1QJ9506yh3FWEeyA
         LSPg==
X-Forwarded-Encrypted: i=1; AL+hErG1KvWgZCICVYc8GXv9+qZZics2xHkh2Hax7ad0Rb+UT2rwUsQjCYqvg8sPMU0sxrS2mN2yPUIVWwYN7Hd6@vger.kernel.org
X-Gm-Message-State: APuU4Z+4EBhME+S/ks9H4vxV6APeVBFFHelBTjbr0yGEUBwIXYrJC0VX
	9S9FgKgDfqE/BfiGuh/kPTSpzeyjlq0KPAxfd9UAYhS8onxCPl5FKdaZUGTmvYpjd12BZBte3UN
	Zpc0yyzICyNk28u9qJ+GcqvFhd63wtPqfVf8ekAakrbkwEStPSpSGxYNUCjLx3NLUOYkr
X-Gm-Gg: AZFdTZci5a808BW2lp0axeKoSfHf1aBIF136YI4i5/s7SjE1jiwuMdOOaayrP9Urab0
	Gj4xInlqvcBNVvBlEPRUKXQYZgCrfoKruc41SVu5vJiBcRM9LmRcvo/p0k4NAaMKheDWMR9jvBT
	hbYwv3M/lZHTpvihL//2vAfCdKHDQ8fSbu4xBGhP//dSghtHC/3XR+8c++ss6dh2EYpGKBBlboQ
	LPoBFmKHO6rKZKHTEMVBVjHfqmHTFG3U4KSTA+rOSIcy5y1CJZLZggO2tfvb5tM3Tumn2zFOwkj
	K9zky9SKQCfKhngKWr5FMzzIydY8a5LhL+9t+xtY6TmAnT+fB89Deo+Xk6GxgwCk/3CpHy/lcbH
	MEYM6q/VpdrvEnbtG5hRtRVaWm00gGQ25USeX4yMe4N4j7xDQLq9/lxb7cZmCAn9lu0hmpfU=
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586480011cf.2.1796032289789;
        Mon, 30 Nov 2026 01:51:29 -0800 (PST)
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586479641cf.2.1796032289321;
        Mon, 30 Nov 2026 01:51:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:28 -0800 (PST)
Message-ID: <33a24c41-d552-444a-a67b-9ee3a2469ac5@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:27 +0100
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
Subject: Re: [PATCH RESEND v4 17/20] arm64: dts: qcom: glymur: Add HSC_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-17-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-17-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: bjGtmNNu8xz5NIDGB505pn202KRyYJUP
X-Proofpoint-GUID: bjGtmNNu8xz5NIDGB505pn202KRyYJUP
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d4722 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=Ql_0gD-Md5tm3pNnaqUA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX/s0ZpyPLAJtN
 jlaClEkV7eedywcYgrYEOGHmIR6FebvOQkwAaZSjSvMNlVeBIsRvCKmjbbXA3IA0SrK3jeyuDW2
 I23pYklruYCNKJgd3pxayYOxanL/yMM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXzngB4Ooij2W8
 cTzb+YPuw204qlEpnO2V6Vxbr1a+f6o7qIFehcNxtGHU+GueP1wDQgqJUDASRCPtfFzXjvYqso6
 tYZfAetcSRbks4lfobEZbfcJch4ZA/LfASrTwrs+xSs4F4w5Dm9H5ku9g2kIbx+/BrAjdT0TAcY
 C+/qQh3xwaYkSXW7o+oEeJDOJi4fBzr6fO5N5eiwizp5qLD+XxM5YpNLl+aH5CJHebe4dlAg+fu
 HEQzZakytq524VgO7EJn0kxAfhH6ay03IgvHj91THtBysaHUaXZdAqAM/EUxUe3WAOrhcj1pRVp
 FAUwcksOIVXRDIsTNRMcqn2AVtnKTEYgqKNi6rdokA6zQyBb/PxbNJqqCqTAeRlQTTh88uKut5p
 xwq4GOU3fVsIpoYOCGUnnO1/SY1QlVfsWxtegFjJSC3MyIWVKNLOm/vHh8tBVn4fnNKdRP8WZtM
 lGA7ezujPaP1nZy62rA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Glymur the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on HSC_NOC. Without an explicit
> interconnect bandwidth vote, the HSC_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
