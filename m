Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798157511;
	b=ikFqCx9uP+uZBGB1mv3dMsQMEhz5oiPyfG1oZFe5Os1tJ9zI9z3wMuyYClyIO20Bq8Nv
	 EIiGkLrMsOFqk7TrFcMhfXywYmIeJHQ/lB5IiHD5pJ/WZH3oWODvyQ/X7hrPNZD+Q3bOr
	 cOIIKsMcwXEuWl2397A80W8StT0zA1zLaWIHjW/++AljxZWHrZFG/pJeq5dAA0f//2hu4
	 YlDON5mVDuAwmfezdf7DFrLqP2IkA/9jyNhnmU5EOVun3oz5kCfUaGxat/npWUh/8xUoK
	 H4urLJi2zxiceFIWWcFXeFiugni7IiYUZRqQeH42ex6ShUVcH6otpwQx32y8FRvPwrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798157511;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bAycb0GOMAFKTG4Zo6z42sFSpWREqYgKFEVmqKbP2f4=;
	b=PDVbLP//7B7djnXk935pkcMe5XWzn8H9ROt/ZnoRxZSTsis0nUV3eTGRr0yS5UecB0sh
	 9ue7ASm79G5qYbY1mzOM4t2kDYAzqojCQARgdlFeaa+3YEDtoaY4dzTRgokl5EuLly6tB
	 izuI8x9J1Rk/SsqeABKL6v47seV55W8W2xk+ax4aeTXTLV5z+9rlYm3tPL0rA5ZDWd3T7
	 Oe+dOII6xO4yqaCSna5dhorpIfKEYwH3fw1FhKuJ4heGck+XB3tJT+z8SjIDhvt5e47PL
	 b2GCghOXKWWCWkLKvnORv/OuVtoB15feL67/gu58inZ+E5jcHLhC0bbUqTbUo7Xgzcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6GVrS85;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy73Vjbw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0E98606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 00:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0E98606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d6GVrS85;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dy73Vjbw
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BONwxmh478337
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 00:11:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bAycb0GOMAFKTG4Zo6z42s
	FSpWREqYgKFEVmqKbP2f4=; b=d6GVrS85XNDZAmTZFSZJeSnOCbMn490qnZqK3E
	bTBz0oSil7Rp/hFRf14AgyGWYghGELJjzTSEeC2zSUYAszAAZ/zmWb0s7TgBR8bd
	qKYIC2yYPnTO075L6oN2OlQYDNPcDc5rcGy5aeEkVLP8b3Iubgls9C0/12O27O6K
	ygdMDUckdiZCy3fkdl3hmGT0jcn0xIMLpggqgviaIxan5AX+XOik42rEjwgaLySs
	RDmsoIpu9AjXKSGqn5zH1maxi0v8wpdeN7aXYpQw0VO4tr0Rm7k7J1+cqKVrKZCD
	W7/RYBW+Ajyn8zPQ/2hiwRno5ZD+ub3C/NH7fIA7F6UWjgvQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrnw740xj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 00:11:49 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9308eafb465so422515085a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 16:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798157508; x=1798762308; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bAycb0GOMAFKTG4Zo6z42sFSpWREqYgKFEVmqKbP2f4=;
        b=Dy73VjbwG0ee1P0lmZcm6xboBMNKMo4dSBcRhhzVkTtQIeUUqjMBY4JDi0qJyH/4Ee
         0roJOsVTXUhp3T8sCQodUcaCN48ISVEPSi/dTrjfcar98WIzXHTxmL/DOuMAYS+LKf5c
         a5sltrzkgGSeFEOnM/A5ggHB+WDmGxNH0Hb22UitIi3bv+w0EVqzRREM/dIl4nN87oEL
         uvwiVJU3wX72B/oTAdnj/e9wPxZPjc/md12azVvdehjslWN5Dpqzvg5npn93S6B3WdOB
         eWtUCV1RYohGVFWsdCWUAymY+q9asc+AwNzb1KQ1iT2UGf9VtFMibSOMMtavn4w9H62F
         FtKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798157508; x=1798762308;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bAycb0GOMAFKTG4Zo6z42sFSpWREqYgKFEVmqKbP2f4=;
        b=OJGsv0KnCDNJVrwgfGtw0JbOUKa0m82QPiMXuc21vjfU5xt06mnJ9Kssl/OTLOq/AC
         Qj5DljMB2izWqb2orObb8W3UBCXXQkullW0QkEvYIEOKHRkh4XFTF4scHoenIxHld0Cd
         SIvfEeubQ0K6uZwS25dKZ3E5AUtDOPtOpSirDOrDUDc5+bWCnv9mo2Ng6GlaRwRFqoE7
         o1hxg4F3R5qwseAf1xOtsYNMsKExqtyOudrPFQkqeAM4aK7ekFO/2TlzsJwkvdlUv3z0
         aVuFdppjQxAIuCOPxbyzSYmXMyr8vdcvh6RJxCiGe1XCURPSYsd3k+McSCJuOdsNRgLt
         mKSQ==
X-Gm-Message-State: AB4q+uG6+hKROV4fLuSTZUIOKmqvXyuCKtRp7Rx/KrhrfIUXqq9tvsvr
	3t8WdTzTvm3M7mynzv332O9/qyWWIipWjpRtWTPfgfNlZ/IlHfML/8Q1GBpxHyBU4YrY0ooVMW/
	kbDsMcN5jnbb9v7y3KYXb/HATCWJhG/hKgfQaXQK0/uJwNa34ijjWDOiaAVjB4HgO5P3C
X-Gm-Gg: AZFdTZfOm97KbObTr1BHOLiYZqxEECunFnnBG9fj21oSHPeGMD15soGALYksN3xoUen
	NmVMQTUFD36T4ljygc2jWR2y9VUTSCkyJhlOTS1Kz/yU79xzv7yEo59W4YdO9d4yiRU5O0C6L1O
	Rblx/EUxoNXEMv3jb8yCNWLo+gw3H4CfTD4tWx2CSG+jq/rZUibzTwAfQruOsu4XWRoA9d7GlC5
	3r4qCjAK5aeb+V9aqk/f5R9Hvw8UQ/husGehsu6UhHEl313tIoxmiHIzK55aIaoxzeruyajXfXL
	w8ksk84ShqYmtFzYWQq0zf5n9I+DfV/9pTIEdUo7fYvR2kvOsEMsVmEYoI5emB3IOo7FNUPUd0T
	zWnOpcJ06lz875WjwJojQUYrTmTJj3BT1lA2G0xjwm6dZPl1nnI4U175mnxlHkyd2zAfLHia8GE
	scvaIRDy8/9WoTCT3UQDppI//JfseXaD3L5p++XNk+NBLNf7E5FKTG1tuqNkali3sqVqpgdUG2
X-Received: by 2002:a05:620a:44c7:b0:94c:980b:c2f3 with SMTP id af79cd13be357-9562926435fmr1980554085a.7.1798157508091;
        Thu, 24 Dec 2026 16:11:48 -0800 (PST)
X-Received: by 2002:a05:620a:44c7:b0:94c:980b:c2f3 with SMTP id af79cd13be357-9562926435fmr1980550785a.7.1798157507682;
        Thu, 24 Dec 2026 16:11:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bfc3b6cfaasm31691671fa.3.2026.12.24.16.11.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 16:11:46 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] regulator: qcom_spmi: speed up voltage changes through
 the SAW
Date: Fri, 25 Dec 2026 02:11:39 +0200
Message-Id: <20261225-spmi-saw-speedup-v1-0-8941a399a12c@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALu0LWsC/y2N2w6DIBBEf8XwXBIXUNRfaXyA3bWliZeCtk2M/
 156eZuTzJzZReIYOImu2EXkR0hhnjLAqRB4ddOFZaDMQpWqBgVWpmUMMrlnDsy0LZLKVjlGAFK
 tyLMl8hBeX+W5/3Ha/I1x/Xj+jcj3LX+tv5rwLrHEeRzD2hXWKI+VHwBBkUHX1MSaTDWg1sbaB
 rRWRJUR/XG8AXYXphTAAAAA
X-Change-ID: 20261217-spmi-saw-speedup-d092aec11d29
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1051;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5bIHZlK+cIZoWOCplxh50x8y/KVOI1Re3M8yV5FZ+r0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLbS+GpboyVBIONugp0UHfrCcdAuaxHYc0yFEr
 k/65HId+OeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay20vgAKCRCLPIo+Aiko
 1ajwB/4md2YiAuEPu9laKEOruf/XA6k6eo+5H5T07bh7PW4y3zerMyKfXXw4Ixs6I3Abv8Ma8T1
 pS/909E5NvMGvbhA0YHPUhiP+WuuYL/kGjEV9vy5nbmo2MfvFmqeHbbvBnYGQ+7a4F6YSPrLaku
 RGGs55Ej8xFMbPbO6sbo1z2CKMDu4HUgP4hTjcuuXvmVfRHHu9rkAtWKWlh6w/oNpPsp6JzPPgo
 Of06+QdHPY53cmuSa+RciR3T60bF9WPKDfdciEt4bQiu7BbJcrMAnZTcEBT3xGu0a+UOzBZBQzo
 usoL3wtchwzNcvZTFOD6tkGTbCtBDON82G8l0fV7EbzUuE4B
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: R-fDMS8opDLKE7Sv7z3gIg4_mV4KXPqs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwMCBTYWx0ZWRfXzr7WSQ1XX6uz
 sjFIWcOgM9Qucbpj8bBMBkQD6/rOliSM7Ij9xBrQ7Qw4KsHbCSRsPEy8NXsbpzdD2a96nUqqedv
 tTYm72r6VaSN7o5PSHHWWvXK0FTdN+9MxxzS+7u9jxE5JcBGlpSFFgpT1ma6HTEMPU3ggqo8oKc
 dbZPTnTC4Db3bCbYime57bA0ei8RJEvex5fLwNjTSCuP81dO4u1Nw4UnU9G/nvH39AfmP6XQuXb
 /xfFwy+zEsksH7m8xu1album/VduXjFPUx8B46necksIkYo4Tz1SUlvM8WFtMIuAapfH6Lj044f
 eWvfvhh5a08ZY57YK+QRj3jJ8I28htJFw13D4g2GiABTQqUH8IZygZEdYhBsi1jRtvw29pahry4
 XIN+Wuwr8jbedx/Dvaf3rXSfdWHHO+hCysTqmDRuYPkq/bl6ArsDWPaLdPnEZGqhkXOR0qE+reX
 8dgP6zVZArVOp2U4MMQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwMCBTYWx0ZWRfX/Rm9x/ktEydt
 2WcSS2O6l7GIfAOTThdsO5EWTE80Zl2ZtlSwtllreS9HLWFe2ykb0kKH5tYxi7nWgZMF8l4LUo/
 luAjRcBopzbaAssJKrlWFQ4qCdj1du8=
X-Proofpoint-ORIG-GUID: R-fDMS8opDLKE7Sv7z3gIg4_mV4KXPqs
X-Authority-Analysis: v=2.4 cv=dNQzC+Zb c=1 sm=1 tr=0 ts=6b2db4c5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=MV6x0H1XQabcLG-kFIwA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250000

On MSM8996 the CPU and fabric clusters share one rail, which is
programmed through the SAW. With the rail scaling together with the CPU
frequency, every voltage change is paid for by cpufreq, and most of that
time is not spent on the voltage: the driver interrupts CPU0, usually
idle, to write registers any CPU can write, and the regulator core reads
the voltage back over SPMI several times per change.

Together the two patches bring the median time of a 100 mV VDD_APCC
change on db820c from 646 us to 325 us.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      regulator: qcom_spmi: program the SAW from the calling CPU
      regulator: qcom_spmi: remember the voltage of the SAW leader

 drivers/regulator/qcom_spmi-regulator.c | 51 ++++++++++++++++++++++-----------
 1 file changed, 35 insertions(+), 16 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261217-spmi-saw-speedup-d092aec11d29

Best regards,
--  
With best wishes
Dmitry

