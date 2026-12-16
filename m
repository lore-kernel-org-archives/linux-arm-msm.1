Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407409;
	b=w29Ff4lc8PoGHitq8D0Z4xe/Fmd1wujOtiSJpaq52qTPDiZkNY7N0RRB7o6HcYiFzY6v
	 ccJsgc/EG2SjK9ZN0Tk32wi35aOD2PXUe2X/1nDhrX7dTdXAHyefrLkBch4K9QCP+0Xh6
	 XbcPmbXJqzW0qsQ6CAVo6zIDZXMXoRLht1yili4AeidHADLRRY8BN8fPDNsG/+HjH9gCo
	 H07257V1ICF1gwB8DJUs5nvxVtlFdd8OcSBUes+3SxdIn0gDBFzIc45nL9EnQSrCx7Oqg
	 n3VbPQufCqY5qGlxkRk4xu7+8kPKlPaFDoMBhDZD4rzB1Yisbuospf0MLZFaRhg/Esg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bFDknJ4fXT/F64E8PkcJMJ9wPvhJrQ/LHupuPtyq1E4=;
	b=gVrCsS/zPD7QlB8HIUlU3fGlpDMArHyx6AhfEX8lLyPzUYJ2LPDi+tN5kYCCoYsEt+qZ
	 uNSGblJhxM+2fvCRLoah4Br1bge2p40Sj+z77VBl5ij9d7b5KOzRwZ/UGMPCiDlbEy+Lb
	 aNayXmz0DlPzEoA78OlkmnZkGja+E5KOLZAx9i7g6K0TYh7V4f3s0LC8e2+aXf40rRxho
	 ZqdNIK0qPBws+6jcqJB24V1a8a3bUHae3yA1m5OdZXzhgRyMKhf6N6txmpj3GMXZ4QCRt
	 623q/FYdvrTia/Q6uOve+EGQkUmz2VykW8/bIPKdPR46Vohtz7NVmNv8CY4hn5VlWQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="B/VHa14l";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ESGw1XZS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D3E9606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D3E9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B/VHa14l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ESGw1XZS
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG5rD3b105670
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:50:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bFDknJ4fXT/F64E8PkcJMJ9wPvhJrQ/LHupuPtyq1E4=; b=B/VHa14lNDZFyL/Z
	+o1R8WFn1jqp2phfZVTXGLtCTHk40rAerfl7raOtGZoV8p2iVyHIEUVELwQe+ZuL
	VeOSeTH2aA1MgrsAillI5/5P9aybvflYgYp6zFUUbU1puCfS/ok8/3NzA3yoHnOl
	zz7lTATyF8PNjDOcGE1TcSvQj2TXjDQIxUTUEP6wJIafGztP60bWM9HMCR+8Vwgf
	9zNlHdlBKX0iMXNhPRMpHZrDrx4I1MeR8lR6/UTsbC8EZqei8HfDH7Le+fRuMuOP
	XrOM/HR1AJHEmwC78SaOl6oC8XnOrhYdVdAEaUuZd/sl4NdWvdY5rw13RHzNyv9U
	euRiFQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1ret2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 07:50:07 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce3c2ba2b9cso49452a12.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 23:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407407; x=1798012207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bFDknJ4fXT/F64E8PkcJMJ9wPvhJrQ/LHupuPtyq1E4=;
        b=ESGw1XZSooA7JxR1b3+FeSQu05WwlA8fjcJjASXCiij6bWB6A84RsPOEB3RvnrNmjh
         MMJBiEcIGIpW6rVU+UTicAt/chy8asTNEo9r7kR/83CWoirDLZLWr5zI7ZCVnSlswu4U
         dfl+dD3nuqVxxNUjjF9BQBHEBsp7K32JMC6J6djZYau6gKWoEs7S4nempdSg3lIPcC8d
         kjaVYH9zgcq2yOVjuxLwbuOFk45ThixMOLnGO3yqcYHWuz4vxJoKyqLp81n98c6CH4lJ
         TRkhlskCYh0/VvzT6WpUXSKTpC6BLGX2lL4l2zC68vYmobd9gLdOBDEMDPYz4LnjpylR
         Qvlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407407; x=1798012207;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bFDknJ4fXT/F64E8PkcJMJ9wPvhJrQ/LHupuPtyq1E4=;
        b=SV8YC8ercUHYsGHvCL5KnZ4Ul9e/PNlYwye700VShUM70mN+52CwQ8BQObcWgKR9OX
         0KNoRxlXQ0U4dL2Maue5pj7woBae/arvuaoBekAXV8iir3uyNKJBpOaVzx0QWDXZZRpB
         vkTx3HCgyerejase3AKU0ReEyilGiD2VphhPAF6Kn91glaB80Ka5HHX18HeIqVNlE/rn
         khl9cMgAKsNbSGtzUsdVw2yPWlH1Wu61T/wGgD1gY3mYo2L9lLg7cXr6mpK7rJ1Kqzv0
         3eXiAJtxxaIYZKO/eW+lz4eD8hAhIjb1mzFh4HdCBbRZojSpDIGsFxHxviya2lm+nYWV
         0aPw==
X-Gm-Message-State: AB4q+uF4OD5d3BbjCqp40o3n9gmlBi7tLfX/VUnGbEZAPx1xXqUtOJRZ
	L+iYMXAL3V6kxEUE5oIVZ6vOKGQBvnHvUOFZOcC4UZhOoT7pAmLSDI7qzse3jFL3zIas994BFOH
	xRWtc2n8pzFTZfWX/pZj6Y73RWc8gGsZYcmMpqg0ebBUGwdI86lc7aXnbHUW/JLGnkV0h
X-Gm-Gg: AZFdTZfatTlZReUZim8pOYBgJYOoGUd7BwbS429CMvhh9y1kdnPkJXK16qqY/XRgVtJ
	sLG0ed+4QKrCVIX7BY4xIWPHNOyPoRJhrav1U2HoCUymabnp43fV5XfylV7MOqFAoRFjHRWYmf6
	GDiBxwxM6ZA5MGzg/zxz/P1f6/e2MWcVUlM8JaxbiwNJLjsgKTkIDkBlq54woQLdgSVYw7bRwrE
	tN+M+HEhUoIS7deT2VpQuqRA20adeFAAsCZ7FBxCDfFfpj/hnwT+U5XU9nlcHIMiWVg/TpkNaHy
	UTZsEgJjx4Y8u625sweoE0aKcndIq64m6V9zUfkfC8LruqM0y0EIpcbL4bSJ3UEAmWVKn9LWzj0
	DMR1fTvtcVdKr7YYs1H7qf1hhrZt7V7LJNRGKUDSnfqukZWtEx34ZSAT+XqlzsfXsEf6asTY3Qw
	FQRcCiB+f95t51DdBqwr2IBF1VrW9pQ8a9LHGHoDSfYP2vhcWDWD2Yw7fPTt5J49usnbTCL3ZqI
	CUudg==
X-Received: by 2002:a17:90b:278b:b0:3b8:a67f:d259 with SMTP id 98e67ed59e1d1-3b94631ccb4mr2773872a91.6.1797407406406;
        Tue, 15 Dec 2026 23:50:06 -0800 (PST)
X-Received: by 2002:a17:90b:278b:b0:3b8:a67f:d259 with SMTP id 98e67ed59e1d1-3b94631ccb4mr2773830a91.6.1797407405917;
        Tue, 15 Dec 2026 23:50:05 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm4368956b3a.38.2026.12.15.23.50.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:50:05 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 1/7] dt-bindings: arm: qcom-soc: Allow SA7xxx SoC compatibles
Date: Wed, 16 Dec 2026 13:19:48 +0530
Message-Id: <20261216-monaco-gearvm-dts-v1-1-39a5230075c0@oss.qualcomm.com>
In-Reply-To: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX5cfdVHpWmqSW
 tbt24Yubk+w4xRiyp7D6cJpxuoI5bhmDOTM0PAH2WdUOHyeZixLj8Z8d6zTaH99Pkck3TKVkMc3
 gXVRciYawDBs0I0M7MF3dTpm4Z8S9cRKuaFsGZREPegm594DW7x6SoPKjbq+pGgCR924DDbnbwm
 gymbc9D1oN1pozM1QxRZ9PhIJrEl0AP+lGTFctRB6Jq5v1O7wW3lDvawZhvJxxhpu2zRF2vOXMI
 YSeNMxT9ou9IID9LWqXPjNW84L6RQMWoGgXE2n1EfnW2YGQm1XPzJer9cG6Yz/sL+5F5zQwv8Xj
 I5df+W1FdrYczq2yCbOFEPNJLtqAkSbcM77ewmUFtLPljhV0IRBO0c8oaBljRJfA/1+wLu6QEJo
 sa7vGIXmV/nm1gtz4DIhuuMd1hsgDMU91gZbwCpK4/hLFY1qQlC5Lj7PFAhSzmNh0Th1wZiXuow
 i+xpDUnSTDXMT2bSKMA==
X-Proofpoint-ORIG-GUID: chqX3iqVwsv0KRR4qRYMcVhvjE84ZdLz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX3vBSdFPBx0mu
 rtM3Uuc4ZEGWHnjFS2K21FiDlxoujXG97EvFdInUorkkoUyIdQyL87yImMfy8YMJMFDrRYyvMLC
 nlUb+B+3jRl0C0Le3pTegZQ9hxRjG3M=
X-Proofpoint-GUID: chqX3iqVwsv0KRR4qRYMcVhvjE84ZdLz
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b2242af cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=OiKXe7W3Sk4siJuWcZIA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

The preferred naming pattern for SA/SC SoC component compatibles with a
letter suffix only covers 8xxx parts. Add a pattern for SA7xxx parts,
such as SA7255P.

Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f..797b040bb4ff 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -41,6 +41,7 @@ properties:
         # Preferred naming style for compatibles of SoC components:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
+        - pattern: "^qcom,sa7[0-9]+[a-z][a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
         - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
 

-- 
2.34.1

