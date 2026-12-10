Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900090;
	b=g0G0RlhmrDwQUF3hr8diyUZKlcGkHoGThNwwxf+zm5ryYWy3enwjvXTcNDw1QrkyfAPd
	 Kq+AVZMGYwY/X5qmkmFj+ShQ9h9ru0vnQgqcegPmqSabLJlGPfRWtc9t7ANfCq5OaDNKu
	 uJ/kxLDA7dwk+B+G9ksxpacVdo4ef6aOe9xstl4FW/w9JDcSYTaH6zr48ZuzOlUxpHcW+
	 w2EejaPUL6HAmwNwx4imGBXiRc7F6K4hoDq7otES9okjUCuR/7mci51Ruuls0bpn34SLC
	 Dbw+ZbB8VnBhHiHN2A2qYL0idctSEI3rYC3SxjahZYbJxabnFN/y40RM60vdh4dwCfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900090;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YH118EteJWOvsOuCecCNBDUBqor9eo4kZaz+RaRwPqE=;
	b=2EKBnCamS1pZ6uZY9fZ7PWi8QBKbgjotmEH2OU0ueq9dKXeMPlhyhKO2iok/nxyWvzxR
	 zHLThYv2DpZA0Sj/cTqjcBT6s7a7+z2jvt/LshDP/UmB/vG9Llpuymsf5JwZm6c6g0B/O
	 Pe0Nnx+mW3YiMITQ19D1ZrHWbNQZhqfOjJ3dTw6IRw5pYl19TuqogoxKteHt3cnNH4h6m
	 GukHrkIsjQKzZW2RjAxo2aS9jYrF9EkW/wYJcZhlU/FF5BB9DiiW8PzANJ1KWJ0YhlBu9
	 xq/8xC81dmPJsDLOGvAZ8b7vNjA3g9JFHD6cKqoK/m45+8vk8Il9WIBmKzzjScLQH3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+qTyH7w;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0higBSN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB411606A339
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:54:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB411606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+qTyH7w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I0higBSN
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7Nqvr098015
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:54:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YH118EteJWOvsOuCecCNBDUB
	qor9eo4kZaz+RaRwPqE=; b=Y+qTyH7w3ZOq2et3dZIA26aFzOj6VB0iv7cVTXOZ
	a/tcBSmMpAu7cDK3/RzOOeveYh0kMh8lReAcHw9odTPdRa/ja7F05qEsCIxMN1zq
	d0t+y1oKJ3fPRCCteFb5dBdNRoCqxGBx3+YTMDQhfkFbE9zf/rmZm8b2Rq0aCd1Q
	bJoVlciW+B/xNOghvRZIGCLTy+UDYvDcOfP6sV/BvsqrOsdrwO74MgEPCs3AZS74
	ZU4oTr20asjsf8bY1y4EiF07tcGoAmJA4dEWKd3orWvvA4undK6dTYD4/E5kmff4
	SAbR1M0/IFLh6dCe7jok02kuEqYxOaFafM8XZgHCZ9hmHw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnggtup-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 10:54:48 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e09f506e8so81805241.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 02:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900088; x=1797504888; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YH118EteJWOvsOuCecCNBDUBqor9eo4kZaz+RaRwPqE=;
        b=I0higBSNsLRg8/bQgSYCv+zPYsF7PdMe8FF2dAnGEdNFTvvEZQ0LV20pzCOdh6DPbn
         kcfpK4CpAwdJ8owbc9jySq0zFQfgiTyJiuPuI7k6NQ7OAVvEtKqtMdi7szSlQH9u7hSF
         MjOeUSdhqxwxKpnd1jRJU3xN+mFtymnMxH2Qk8ti16/P/mGQ/ixkf8AcH3FcWTITt1az
         ILYXyMrh0HsCBxU8BuaV+t7YvXRlbX9UZhbuZuIUHDdGrBLVfm1ki0nuG4zSUJHP0UrH
         qSadv5GUbz/wYn0X57rW9gWZjFLHAJO+L7nfSXFQHFhSBiTs7rZ02FfRWAsK0CZgWf9x
         1cDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900088; x=1797504888;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YH118EteJWOvsOuCecCNBDUBqor9eo4kZaz+RaRwPqE=;
        b=qLc8Rw3eCpbxsMsLmeY7tPsOkorTMUCaObaKrZluevQQnD2tf5oDqu6pIrjsSdmeQC
         jEHPpCFG3Iqmju+hUpBMGzV8PeqQzZ3e7VEPb876xqmrLOj54ITqVOMyezjNREEZwxte
         VrlqxY4rb0c5/mseSyyjhJ9ImeX/KUJ7Foxrqi58JwhPKFCUApmAnw5gqxKsjHhYe0BJ
         iN0itV/5rrxUgL282bxMN4QhRdXX/ncAh2ni14O1Mi41MF8TjtdHhltNZ8dCNZBd6msN
         FeqyIW7dN5bjd4Lt6exWr4mcUlyVkXvzmdxG9tWyVWQhaBzpPT4ZspsI9lvayC1wEK6c
         gv5A==
X-Forwarded-Encrypted: i=1; AL+hErGW0DYqoq0A63dJuaSB5fe08kzC+EtsYtw9qH17gkbMaH3QTgfP/lOh4VAK8dTzx4WVfyLgFK4UPxZRaDBH@vger.kernel.org
X-Gm-Message-State: AB4q+uGRz8P1Ma9CZ36wcDVdLe5LLEmxf5yKACl8BGFLkBWM1YKDF8EK
	PdfGrIh2/Uk6oNqlPb2EGd+kWoeX54EoT2TFOn9qnr38IK2LArVa80Catp3Lnr7Kzw00+lBwUhG
	xNbLvYkWqdiHKwgmMVSq4UXBnTSxXKsLXyGv+2VoWZWSKfdGARWBKsmuMtMYF60OR5pPU0KW6li
	GS
X-Gm-Gg: AZFdTZcGn92Um2HZqVOOp9Nhbr+bbTzQW/YA4J1y0pqYKiOOjh0qSHClOZ4sTGsR3dR
	iAW8fmZiiIGVoXVAzWTLqxGWbtsTiBlrigSui4U2K9OZHc2jUoCW6ukEbjSU8OJ+hxwGbxEjYBX
	WvJJkALklwPb+D0FO3OlPrEv6s0O574+/jqVtT0K1W+fvyo6uMiLhk8fS17oYMj2LwvxoHbFOH8
	n+0UPO6OxkorsbSEYOOoxUU8G/rT6eKe16FspLzkAQotAxL/lyqi1k5cE8ADR1mXlmc1jvTMS0T
	Q8LuUX+cqTRc8EDvFeF3KvwnnlOhOUuRAG1XGZn/xZO50gCFG+W7WD4VNZ25xkkXjnSxQKx5F7U
	wpWi3pSUw7kF8mHKZvbl3SGle2MhXzE/ARHop8rxfy6aGE2fMKULuUTiyhc8RCw==
X-Received: by 2002:a05:6102:2d0e:b0:7d6:5e38:3434 with SMTP id ada2fe7eead31-7db48f95ba9mr2448847137.30.1796900088069;
        Thu, 10 Dec 2026 02:54:48 -0800 (PST)
X-Received: by 2002:a05:6102:2d0e:b0:7d6:5e38:3434 with SMTP id ada2fe7eead31-7db48f95ba9mr2448820137.30.1796900087070;
        Thu, 10 Dec 2026 02:54:47 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671555sm11638490f8f.25.2026.12.10.02.54.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:54:46 -0800 (PST)
Date: Thu, 10 Dec 2026 12:54:44 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Tobias Heider <tobias.heider@canonical.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] arm64: dts: qcom: Rename HP EliteBook X G2q Glymur
 variant to -oled
Message-ID: <p5hdkp75ldhw5useapko54bztonehatfe2j3yxccszjh34timi@kurtbrjizsgi>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
 <20261130-hp-elitebook-split-v1-3-6b44d2dde1a8@canonical.com>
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
In-Reply-To: <20261130-hp-elitebook-split-v1-3-6b44d2dde1a8@canonical.com>
X-Proofpoint-ORIG-GUID: w6qtzUICdytvWWjRLIBKjNqs8Ve74Car
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXxeU0rwIr/Hjo
 sbdEDlI8H5gU4Exu0Z1JdOQnEetsEajrniNLsd/gh24Q4PRvlCwH1eG6sPa/aiRK5V39b3fnBSh
 WzIobgNzXMPWgbLX8Y7toWNX3jG1fER27XbhZf7d5HaiTDRlhG/umVKsd4/yVCsB9Zt2GbBJTBD
 FNeq7C8JT2GOuVJo5ffNYlK+OQVFLFg2KHJZnrlmmqG1R+XV8l++wLDn1YxazGuI6Xs2cYFFBFX
 KvosTJUnG8292f45nOnsGIh/ZGr/CKpNBuOElIitJKpJhzF5nkWeguQJVTbQ+Kkv0JM4BkvI5Vv
 g4T7I0o5mLz42cM97/87C7Pe6msWK5S/cFIFffS7NNOE5F63aLPWS6ngndppDMdyQgJGVpBDh+R
 57HrSvJmCMD14UIyKd71Px8trczlQstPvQPp/DppyC1MgVooAvL3ePvPPzV30bQDF3dl1w9EgcX
 ecEWT1lVCxjq4x54x1A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfXzRFHTTyF5OoR
 tJ6JuX0m+S1I7R0JFwiMcwTsftvMY+a0rB6JJVFZcpD2UMai0JblG88U31Ed3aV0IjdKp07oZqS
 GQcqKMMvinQ7+XqUMyY+3gJ+QPzIjZE=
X-Proofpoint-GUID: w6qtzUICdytvWWjRLIBKjNqs8Ve74Car
X-Authority-Analysis: v=2.4 cv=S4ZMU4sP c=1 sm=1 tr=0 ts=6b1a84f8 cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=DfNHnWVPAAAA:8 a=EUspDBNiAAAA:8 a=zsR1UtM36LJEPeloPK8A:9 a=CjuIK1q_8ugA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=rjTVMONInIDnV1a_A2c_:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043

On 26-11-30 19:19:12, Tobias Heider wrote:
> Update the compatible and model to include panel type and rename the device
> tree to glymur-hp-elitebook-x-g2q-oled.dts to match the panel-specific
> compatible.
> 
> No other functional change.
> 
> Signed-off-by: Tobias Heider <tobias.heider@canonical.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
