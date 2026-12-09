Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810423;
	b=J3r3dEuf/A3Nn3/OjwHPoBBUCDsE4GpIBpinuz+PaNZiACbqo6kZ/M3ctDx0g9kbwq5T
	 2eIZ5v4jZCroGC0xcTVyvuxvoX1SWLcnhy4yv7rdDSzuQfbgIBqb2opyMZd36yyhX333o
	 5ZGeKfUI8vXH7b2TgAxNlKz9l9gIdJZupN/KCUZ/iDnwkxnsyVQnCbt/aVeOdqkDb8g/y
	 sL0TBrd+8DSAt4xe3Wjgqw+XAvxJsKp2GscmrcTwU83H3xVqdiZc4Mabk8YRp8+WZVWkn
	 xiBdv/Obhz+C3YRVOxpz39WO+yM7NDAsqo+TuOcd+oOgS9G2DpnhJDOp6Am7OxQjSJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810423;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Po0dHKMiCXch/axK2nzP4icS5TqJd6ydB37ln6h+6Rc=;
	b=ZFGhjs2GmoDFVBtdAmOawzkzjtoO422XqNDd9cSApZ30MhX4hL13LqWF+XdKv//kvRPP
	 5+4FesqVlVWdWwzk3pLlRrr7s9a6QMqQGF/LBIZSLFzI/yW8w+jABuiVbiB+JidGsoCGL
	 DBZtTrEEJpM5B5+dprT/cbIGy8uBUc474OLIPTXeqLDNRQI4a9QCEWuNznbEKytScHJjo
	 Dih0fu8E5GoQpQThJOWevYi3Z4IrMWPQKmFtXdx3N16h3gCx1hVWEoN+dW22qxUNDGm8j
	 +Ef/RLtDTeK6KNSZrGrJj8mf+Y2qSPDzFOBG/v50fClA8+32NINFfJwjDJKlfwRuCOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mrnFtlId;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqsAJ9vI;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287C7606A339
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 10:00:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 287C7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mrnFtlId;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aqsAJ9vI
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aaUN709110
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 10:00:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Po0dHKMiCXch/axK2nzP4icS5TqJd6ydB37ln6h+6Rc=; b=mrnFtlIdm7piCIKt
	JldaheQNXHWpoY5EEeoW52CgxM+EGhNJzJpoKvSlq7Jb9wMOuNJ5YVjQ4sG1Likt
	BAXRLvPJbJXxTmm0CGgwCZkJg8Ocoeax3wCTW3DWiMcN8Ky5kvtbnZj9yJPJeAcD
	kH9UlIZTdEz/YQmSaYZj6nBxN743cw+tN1V0oaLSHkiWryICB0wT8vXfz2/oDbEC
	CvyqfZn9lhPQTi8HMRZnhkUnsZ4V8Pf3bcCShJhv03/JqcuLU5xJQuhtUw2xaCcc
	LVMu1fgpX4ef2R4+axcvpIG8kEeQCIFGS05DqWaLK823sm0nDDKY9BEQ+mCFKHmv
	4MYVmQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh92s0k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:00:21 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55c4997063aso1742481cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 02:00:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796810421; x=1797415221; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Po0dHKMiCXch/axK2nzP4icS5TqJd6ydB37ln6h+6Rc=;
        b=aqsAJ9vISBVERXgQpHTKpw7nLbhJpwLk4+iHM7PYY0ioj7AucsmoVZIiDpvjsM60RZ
         kYqS6Lv3m+fB26JTBgq1/DcfxmQ1l5crVhO/ROKEob5gubiMT+aAjx/45qv+Gcs2h5e2
         j7ieNX3P94eYnjKI5N6rruawYnHt6+sQ5UAwowFaaXmunNmqwstbjU24caofjTXEWQqe
         Fz6agiehrmPLCDozkyEBWcvbUVv6SX9mvAibNkVZ7ehjk6GMwswH2XW3Ffvwnl2iR9jd
         X/gw/Sa/oLB1UAIkKQB+PqLhSNfVFNsHrFtAsOAsYrWgHBvQ+vf80a4Q0/3l+1DCMzfY
         Hc7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796810421; x=1797415221;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Po0dHKMiCXch/axK2nzP4icS5TqJd6ydB37ln6h+6Rc=;
        b=NnP6ybH7gzomni3ojum4HQGO/iCBpXvpp2dpCvOS/O6acKtVmtgqu9t/f1rhbG6++e
         +C8etftBgvt+/WyP9ebn1bLT6nS2AH+JhfK+a0DtYyPvWIVsMpOOUdU3yBn/yM7wbbfA
         UEyJpIa8tMT4pXaKVI9zI9om4MCYtXHwCic3KBBfWVXp5WjybnxS8RSPO+v7rRt1EqaL
         tgkFSsC1zYddFiw2/adp1lqu6C1sYJHm8KweC33u4ef1ZPExtMQHTQCHzMm79ksvObh4
         8CBGcSfJNJ+Ppz1VbohdGicF1NGYmzaWiR4970VxEZHS3+SsE5+dItnMuvBHGe808x79
         N+1Q==
X-Forwarded-Encrypted: i=1; AL+hErEVmFm/2uQRBTsfHYEZUcHu5+EfBeRFnh0m1IR3Usq+3fU0dpVwunlGQNA90qhqFBMMdQ4HWLXrtkbLWAM0@vger.kernel.org
X-Gm-Message-State: APuU4Z+2v9cwmJmB3D2pUFCSSSADlpOyDswsxhLFjpCUT2XXmkrRzC8q
	B1Uvlf9DfFg9Xo6ntv71+nd3wT7JlmVDzb2KscltpyZAjfZ/2ufu4ynPOHcxoeIiqsxhp9kSpxP
	rJz4TLXystBMm6tZkXl11wGMbBwAsBEXx0s7WF35v1TAQlkXj/jKrBolUyoD4xJQbtMxz
X-Gm-Gg: AZFdTZespaApAXZ3AxLg8zDGKOWWbpUXYb8+Sm7AeT9f3yDdLyy7S18PwA3dIqIjyGv
	/y7mgXCW2XErTdYV5Tiu6kP7HhjZX/F28TRUg76z8AGaBVw6Jnv6cd6TKH1tbZY/7eF56tpPjR1
	u1UoOudn0oUnwUuIj87BGNTTuRDYd8H9gtqSSLC7yD0K+ZrIqtsz4rjCmBWrFWGb1XEdxLLWSaX
	M3WKDau6K79HC8wnFUW3acx/YkYC0lPYYxtZC3jHH/LXWu5MSMrlMtkYcN1fscdDNV5BOdofkO6
	rosFcNgrvnR3NPG2gL4T/6K0NiHb0miL3GejkeHneih0dD5dccyq3MK+hziV0ge3mOnPB/Kuzgv
	N5n7lpSSkvQyCe+N9nu0mrYJ7KWKAiqBd99tJ0k1nFxJ/xOPtcXPdaxeKDITboqWWBumduQ==
X-Received: by 2002:a05:622a:a8c8:20b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e852c52e0mr7770521cf.4.1796810421160;
        Wed, 09 Dec 2026 02:00:21 -0800 (PST)
X-Received: by 2002:a05:622a:a8c8:20b0:54d:abe1:b2bb with SMTP id d75a77b69052e-55e852c52e0mr7769681cf.4.1796810420494;
        Wed, 09 Dec 2026 02:00:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c51eb9sm63569266b.62.2026.12.09.02.00.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:00:19 -0800 (PST)
Message-ID: <0e5ef301-7c29-410f-a95d-aeb6c03f6ea4@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:00:17 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur-crd: Use pcie-m2-e-connector for
 Wi-Fi/BT
To: Zijun Hu <zijun.hu@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-gly_cnss_dt-v1-1-c14a52af0a81@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b1926b6 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=wQ3EpnGsijWOTtBlUYIA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfX9zeBHUaoznhu
 5motgtb7B1EZ/y5Mt5ia1qoEj7zpel5Sp7ziGL9jGOB0+yRA2qLylLLu2mdJgmRfjnrO80jYSz5
 EbCwqYNHqgzdvQwvh9Su0ibiCN+f0M0M4mBNbsXADRRyU/HIB0V2LfvxGeiWZI+lDB0RwfZvDYF
 wn8QPJFOG5fySkCJsNlDGbisEEMtPkkKlyDxKmRq/KlyZraU+B3LD59jynxkKoAjMv4R/4P4S1U
 Ene9v/VWaX6TPrxhyYK5RmQJLLk9HBdfaebH9gYcG7aVtOR1+t0RfYCJZoR2usEryBzCklFMEMi
 jbriSvOMe6ufZwsJ6si+wJ9GqjHZc0RjGi2+EVa3T6hHMWLujtYX7I4J8RlJEe915/amcnjd5fn
 foTTeLqD/zbCGWlZY8I0KCRWJZSSBnqoeLGXNZ9K8No5dCWFRw7CIPI9s2tQORClbGVXoNrnilH
 XSadYGAx9CqNh80cOaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNiBTYWx0ZWRfXx5lWb6PnY3zP
 A2nJIVtdp5hXtO9ASc/snwn4jCdgv2inhmpO6P0XlWPFlT7HkRngKOlqHw+PVEfKk0HfYBBJQdn
 QxGSoz67S5UC+IiaodPJUIzQasUm/Rg=
X-Proofpoint-ORIG-GUID: cEqLPS9kd6p-JRJc0vJoXtrisJBvGX95
X-Proofpoint-GUID: cEqLPS9kd6p-JRJc0vJoXtrisJBvGX95
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090036

On 12/8/26 11:01 AM, Zijun Hu wrote:
> Glymur CRD attaches Wi-Fi/BT via an M.2 Key E slot. Change the DT from
> the fixed "qcom,wcn7850-pmu" to "pcie-m2-e-connector" to match the board
> topology.
> 
> Assisted-by: Claude:claude-sonnet-5-5

This tag is deprecated, checkpatch should have pointed that out

Konrad
