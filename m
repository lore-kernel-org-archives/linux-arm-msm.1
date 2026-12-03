Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796276913;
	b=2fcZU5RupP+wUPYkZ8zlGQPAphUkNuT40VJfGDkS1N6JGHrbQj68aZdSwn+njXDz7QYa
	 K+pmGfgnr4559WO1SYTfI7FbR1mbFleZ/pULtTDO15Hdv93GSOQI5HT+5vaUTKX4ggjb8
	 fmCwNj8gvV6JtuBafztxXyMW4Ptz3cIeZSwFTUTo5WfpqIN7dkXVG1DngHWKYRaQg1tli
	 e8u4OVU+UXwK4qWt98FRdNBgw0nCjDwkjsO355y/J4FtbKa0MM4n6I4VMux/ictD8a+gl
	 W4tfiDQLiqaKWQ25TUdDGrHaUwxVzpGUcHeW6wmJ8culNzJ/T7OQJq2n6NCycsGDcIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Tq6EOxAqWqvGto693EeJYbZJIAGsZxcbNclH33d24uM=;
	b=I6GMfMDeLsn0eweBIjrM4nT3TKpKWBWlU8iLfpNJ5mcAp/UfERZ8cGrSyBZ1t6dFxyb1
	 9tcNs16N36i9pwQgiwXnr8FHoivHFrxD+WGJq987Lj3nUIitWI0UR2kNUiO0cTbMt69t0
	 4P3SQ4j8lRl6D0xm7XVOavGgLM9t+lY4Y45xJBohPL8V1/vRE1PuSxKWicsZGmLTvgXEi
	 9VvxLBUtvoCnLNdKhSYydbpHfcNe4ZczKnuSWI6ujkMreL5U0MsdIbhYsmNlLj+5RnzGm
	 hbuL3xYBzs2wG3Tb/DpjXcEO2hLmFfl9+f80dCQgQvXLyQeMUVliQGhtuSUJWbsj5+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ciY3QnKZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U0ROLLvl;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C418606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 05:48:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C418606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ciY3QnKZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U0ROLLvl
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B336Xn13395575
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 05:48:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Tq6EOxAqWqv
	Gto693EeJYbZJIAGsZxcbNclH33d24uM=; b=ciY3QnKZzcSnlNiiffZ2iAEHtPE
	iQE+6OjHf5PbRFustgVCDkfayoV5r1QwjM9MY2YTYVoYlzXBrLkvLkwITyhyfL7H
	JjrjO0h9rNmnZUwEZEvcL1ny5DhwQwXTE5orVT9kWdWjk3LhqflB3SaMNEr1jTGd
	UAJ8ebozgAcr/ZSjk2Ec/tb/EZVIV+dn1ivDDlndV5AsV2IjaYTYlqMO3vfr2ZYe
	j3fG/PNmpFP2w3nWUJ9vbH39YHlj20rmx9sq8eO0FVYBvkXgr2NMNJFzkOsjouk+
	2DW3AQJZWSTZCWkX1Ogo8L3R3ts5gHhZqAMjcu36TLa+OnUQJ0ljUU4IsaA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr736vj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 05:48:31 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cde6bb2c56dso7498057a12.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 21:48:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796276911; x=1796881711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tq6EOxAqWqvGto693EeJYbZJIAGsZxcbNclH33d24uM=;
        b=U0ROLLvljAXta90Zzbkrvnp5eIZl3BTVbhqb92CEeUS+rV5mrDPdQk1XK/H3Rw1h6m
         p7Ry+TkwHzjhsa6HO3LsfWxn8+KiXxzKRUrSxcnPpN5U1rc6n5JWCQ75rZWtoHB5yDAT
         ta12TRazS1pUGCsAILdZ1fIzQZxUwgfZNqQDfyQYkIcXQiWf6zib0OyD4oKxNfMXn18d
         nOpD+zIbwsAHeXsH8QZPv+XNQzYgWU7ng8PQG33yj0xsZpTamxbLEp04djehUBj6+ILs
         iM9H0zTxOjK1eukTvkihps4YbFSsHEYxoKOSXoxwTaMAjFW3XokL6+OhxMrMentsJ3KV
         gTjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796276911; x=1796881711;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tq6EOxAqWqvGto693EeJYbZJIAGsZxcbNclH33d24uM=;
        b=gZ49fhXDuifkOcNhzisfJE0dR82Qx+wGyAUmasHzVDRynoFYWl+9XA53C93JZs6FTk
         T1tC6yUmx35qhr5cUcvLGPGdMfI5w6Vhz3VzdXmeKPHhQuR1QcU7mi01yytmhWMPQuuh
         1pZu8kGroBYJeUafhVdOEHBjaQGnuN7X2/mDFiUHRaxMcRfQYu9j/JK/nUUDnWQIhFPq
         y97mjFOcuFkgfIvhkjRSNhMAQpZM07t98nvaP29m5bF6fnEL5Sp8fjnXq+fLYDEdA8QX
         pB7wGcbmP0AVYg+aFFI5Zn3Vq7X9PycUau4k/y1Z2o9fasBG6L/L1wXuiG8zFg+4g4ze
         nbhQ==
X-Gm-Message-State: APuU4Z/AZ9hoDBrqRe4utedh8kp7fucBoSYKwkSI7i2GE/G7kj4g7JwT
	hRbBQqYZQ1UwGn9tK8Yqeuh4xxhILpJUfxnVEMOmvCIuZKpVD8SuHuKEhPiz47r7JMEIsq5AgLA
	bQjLOQXC52d0HZyNK4WVi/Q9YebGFOJCfFuYYNHY5kDdWzCQ42xcv9I5rCgENrxtcnp1zhw/2Xd
	gi
X-Gm-Gg: AZFdTZcrkxoQKZYzCoTTcgPRJA3dr7rcdlO53fzIrrMJLdSFlKiHYdUeJ7bpdXdMNkY
	84mgiap9dfZhuXrF/HCc8HU9lq6mK0YX/ygFWA4CJclyBOuhvIn1CrCbigBY67kbwiJ/A4jhmIH
	qsU0kvNLsew3txZP1TcSuYrDwQ413oWqdBv8k4hy1AUX98/Z1d+9eABlJNniI14OvFAuxcMSuW5
	R0ZGfdoaAJj34nmsdkbzDA1IPtX3na0ldLOKMJWdE6rfl4eJuBxqxIgF6C1xTK5SVEVOZWCs8ei
	KKkQ4WDbxzGPbriDlar+qcsNSV2488a3ziMBmDXzwWaeT3BGM63Y7CsPRomLfEeD5MP73cStf1P
	dJQ1IxfHat4zv39EFeXKn7tp9RvMqBl9qvEW+O/0wukktzIt6fU8PSvrDlm3LQrXqKpzAYTIRmQ
	kfjA==
X-Received: by 2002:a05:6a21:4d8e:b0:3fb:a69:8480 with SMTP id adf61e73a8af0-4014e35c584mr42086186637.87.1796276910907;
        Wed, 02 Dec 2026 21:48:30 -0800 (PST)
X-Received: by 2002:a05:6a21:4d8e:b0:3fb:a69:8480 with SMTP id adf61e73a8af0-4014e35c584mr42086169637.87.1796276910431;
        Wed, 02 Dec 2026 21:48:30 -0800 (PST)
Received: from hu-prashk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfebdbasm23187935a12.13.2026.12.02.21.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 21:48:30 -0800 (PST)
From: Prashanth K <prashanth.k@oss.qualcomm.com>
To: pankaj.patil@oss.qualcomm.com
Cc: linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v3 0/2] Add the PM suspend/resume callbacks for qmp phys
Date: Thu,  3 Dec 2026 11:18:27 +0530
Message-Id: <20261203054827.511437-1-prashanth.k@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <f0743b59-f782-4913-83c3-1bf51b97de5e@oss.qualcomm.com>
References: <f0743b59-f782-4913-83c3-1bf51b97de5e@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfX9Bjl6s+fEoZQ
 U9/UIw7puucm+zugZS87NoSv8nfr5lfRD4BARFU/IwSRAZQ215KM1S19ZsPGroZpD2nMrbzNX8z
 tOZ34Qbzd07jtJvg8WBmUpqAWQkUdbc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAyMiBTYWx0ZWRfX/Lqx+DR4pvu0
 qkOxudvB4XPYQ9FIhxwZGILswQm1PX7jb31mjCfVWUZlPEikLx5tktvZDhG/YVoL7L2viGnXe9n
 QM+ySIIuihUI1jn4oVMiUmcAOjw/nw568I1IhNvIu9XAQGmItxcFtQZGSvKIuL5Rr+755QV/aDq
 JqekKNedB7k3scLhNZ6m0c3GJP+K+NvEnm21Uby3Sx5fD+ZL/Qa+FbX21b41MFYu5lpTciTk4g1
 6H/NV0dJB8Zwb92mDbwlHbHVbj9qjOfuU4Yc+SV95NKMVNCuZnJkC8y3A4lZpvZ/ifYII2hOEHr
 /f6QcrdYzsYtjTyoEmZ4bJ5YhO73Bh1meDLcdBZdsS1iFWbdAOWp5usRvg829dW6vl47Fp7w/wi
 vpDB3jojbZ4uYA/Gm2utJxf45ZcFb6+Xv0backBTmZgJNQfKMBJrT2ekvMjKBcz5+fAOR0rEhWZ
 zriKXWTzPB/wuKY1PQg==
X-Proofpoint-ORIG-GUID: I84hGDLxaN7FhMq6OGvkgnI3a2Os0l2r
X-Proofpoint-GUID: I84hGDLxaN7FhMq6OGvkgnI3a2Os0l2r
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b1102af cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=4iK0o6LIXJYusIF4H1YA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030022

> Seeing a crash during resume with this patch on Glymur CRD, can you
> share how did you test this?
> With this series applied as well I can see the same crash.
> https://lore.kernel.org/all/20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com/

I have few patches from DWC3 present in my tree, one crash that I
encountered was fixed using this patch

https://lore.kernel.org/all/20261202100815.3144017-1-prashanth.k@oss.qualcomm.com/

Can you share more details of the crash? Is it caused by this series?

On a side note, please keep the person in either cc or to, so that its easy to reply.
