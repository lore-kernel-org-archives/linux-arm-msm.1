Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999615;
	b=iO07GxMZ5B/zf2PjsG5s8i4bDc4QQCHFfc4EdW+0jvVVPlgSYcDNb0wP9s7bZWJ4uJid
	 4aH2r3VJDT+PjUNUlVk4ShPwHImPdnThczZ09h46jemc57cNdwmP0RBr2p6O/U7Bzca6f
	 X86ihwb9J4hM8zk60M8infXUJ2w9wjRuKomKVwa1WSMVBDxmKwjf32TpOBiYV2kNoy40e
	 8XDRT41uWhlfl09F9BbVIwfmjRUmDDygkCekEM9lMU7atp8ipalhXI7GOgLnxB8pA5OJU
	 HSQsFEeGFLzb8NPwJ4+h6gYLrNIukbdDGYIG8zwc1SdTgpbnq1Rc6CbdZJJR3vMzTHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999615;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LksZM7Zjw6o7Fes0PeGAu5bEMDuMu7lQg28luDCIjcY=;
	b=hQ//npLYBXqOKzktPvD7Rm7qIpr4YosC3scAgkrONL1TweGveb0rNW4Q5ODuXCzhudDT
	 3GYoiMSIrR5eDiQ7ynp1wo2SZY7SSqUca17Mu8H3HDgw6a1oeGflzXuebWl729PvTfWbY
	 lufgjN2YjUE4z/9CYHyFVb7qo2WKa6LFgzreAemKX6Yg1BpdVWp1AfSulqpdzoYMze640
	 esEw+x3ZoAi2MGRC4QJxgUMcMO+0RF7X1cqNIBum1W+hiuVj5V4i0YWy6xshNW92+SyeT
	 oM4XmuIase2RickpGsuINNNkAcka7NvjXHJTIKhMEbCgHLLnUfWJZP2m0NstXYwnR/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="bSh/SLBD";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Q/CzEJNn";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01733606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01733606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bSh/SLBD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q/CzEJNn
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5SL1473675
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:33:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=LksZM7Zjw6o7Fes0PeGAu5
	bEMDuMu7lQg28luDCIjcY=; b=bSh/SLBDO/pWYEqBGOsEeI2olpy8SeQYNOX7Bo
	s7blKpzYnPxOdyHQf9FZUM1UcXZIzXeuKjG11+AZ/BI46lNhQ6vj4sxukMX0xU9K
	1Irp1dfFYl6IJjcRvzdxlJL5Jkd2aTPIGYTHGdAh8udUk6HQAVoUi7Q9q8jB/n62
	dLbnOT1ixU41RBQMifvRg9x3q/RMbedcEvte9pRjrT/uD4v4XggmBJ1FjN7DL8ep
	E8y9LSC99wVRMVNI0pOaQY7DA4pZu6Uqs8fv9Z9l3DhrdyG7wlP2yjhFguxlUkhk
	7WVd6PSKIKxl9hKUM4uZuaKLDa78A+LaGABQXJi9qbhFzhsg==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbtf1mr4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:33:34 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-998a2b06e4eso101558241.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999613; x=1797604413; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LksZM7Zjw6o7Fes0PeGAu5bEMDuMu7lQg28luDCIjcY=;
        b=Q/CzEJNndKU8YJZmGcUcWASmEKkXkuLNiDtqR0u4ytnnY+4ElwGBAJkLw3XVyvd3tj
         s+QcFBEaqDCrwYtDSnBuI1fFU4GtvedkPdpPsPUEWEfA97tNTnGt9eFoinMiBU25NsUK
         swF9TsLLjPFBJidBLoU4fDQ9R84UqG0QcSpQdxhqUaeL8gGfZl1f79MSHZ1wtTymPwAH
         tR2U+BUpfrMh5nscgpXhPH8fm1MpRlgfNsfjqeCIQkt1jyv4t+3nT0S8ox1M6CaJ55wW
         +l0Yp0Wm/yaH5Oz+N2IgiJJysICht88Ti4++iQThgVW1n7uU5Ik+qsVcFlFLqmTpPrRd
         RB+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999613; x=1797604413;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=LksZM7Zjw6o7Fes0PeGAu5bEMDuMu7lQg28luDCIjcY=;
        b=FBMoTS/BTuxBnwScgfitA+n4cgHE7SZZnXEFAq3WDPNy3Euo16oHcSPJq8cA6DMrYE
         yUHPWUTLVIwuR+IK4Q0uIcRZeB+LHB3wEgAntwSdspI0kKjoaotOvkJjZaLZvGPHuDTD
         tbZHSZUr2/n0I+s2Q0wU7ruPKElD4xP0GDiMFVfbrVNYc7Qu9qRrzxzH6jjU1ptJ8t+v
         DpJqU+GmtPfJ8zj8Ti7N+NhGs90i4hnYhL1brLFLg4jQz5tnlf6QhhRxRpBGmGDL2KtV
         9AH2wyn43f2AsCpCnpCabYkNs6wk0fvyYKcivA73/wmvGOPRBk1E2Pf7uy29QqX2VcJi
         DWbQ==
X-Gm-Message-State: AB4q+uHbcot3lJF7hEcJJjvLUqhV6isHJ4eM77BjKqJT1Mu+3Nv5iZ8g
	Ak8SoLowZRKoaNgxsn9hyNwrfWSjflUcduAX4VfEYF5gaJ+xCtYPzBQNf0DpFAHOJS/5V8KPZbG
	58HxtTLJobXi11m9axs2as2Y6DXr5k1MAMnRuHVtLuLKJGyVBObYMhGBJeGL1HlJXDtVD
X-Gm-Gg: AZFdTZfxilzEaGw8KA7qYMatuMn1tWt1+xOHtJCg/rqDu2PDWwPLQvmbQbrYtpQcRH3
	RxbWC39XAh14PjOQMP2aYxJRngCbXPF+6ynj146owutIn/gVDT2N7CWMYlhkE+pBBaNa8zU3io5
	5QR/f7hWLS+wGMCZrpaHt48X63Lv8q7LeNYKzJZpnqJGuCIQgPmoCNttL+HI0Pj2uMUX7YaP7kd
	xYmu0oY43uYIuPK+8zfgBb/Ye/l19lqxbsgUnHv3iaIl9o6YaW3bf4fwNlUsVBUjTPoebMWIJCa
	NIbeYgHNPHsd8nJVfzUdZlbmkZKMQmjxazJDnVj4zvRgcSXLWEpuMeSBuuNiqfUiJomJFNh647N
	/IUGPXfklXvr4M0/HAnEDNUarGFACgHRlVlP8TbH7Q+YOF5w/9JCb+56Vg/2mx1aWNLn9DifKn5
	zQ3L6ptNvuLbF8lClx4lc/ffDYMqjzJJ3wLrZWFEZyk/ZmO+YcdSPDUq3JTnNjIbpts/5TBTuAn
	A==
X-Received: by 2002:a05:6102:80a4:b0:7a5:7282:1994 with SMTP id ada2fe7eead31-7db730ff85cmr2182611137.7.1796999613278;
        Fri, 11 Dec 2026 06:33:33 -0800 (PST)
X-Received: by 2002:a05:6102:80a4:b0:7a5:7282:1994 with SMTP id ada2fe7eead31-7db730ff85cmr2182574137.7.1796999612689;
        Fri, 11 Dec 2026 06:33:32 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27bf1a3asm47532135e9.1.2026.12.11.06.33.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:33:31 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:33:28 +0100
Subject: [PATCH] dt-bindings: crypto: qcom,inline-crypto-engine: document
 the Seca ICE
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
Message-Id: <20261211-seca-ice-v1-1-e33514f059cc@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIALcJHGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3eLU5ETdzORUXfOk1ERLE6MkSxPzRCWg8oKi1LTMCrBR0bG1tQD
 uOBQOWgAAAA==
X-Change-ID: 20261211-seca-ice-7bea942b947a
To: Abel Vesa <abelvesa@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1252;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=dMYRquq4lEiILWslik7cDcg105LPVP7+z54QaMTcMYY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrHAm76OjOU2B9/UgxT/zcF5S7Pf8Tnw3jN0Ho1
 0LvUaEFFdGJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxwJuwAKCRAFnS7L/zaE
 wz6iD/0VVJz8nP9QYwmnHilcO4srdB/l7aaBycRFYDHe2m9+rswTj9wn+c1AF8nOUsHbmHnBSbY
 qGbAmIkFS8rYv9zH8QyWrj1if0G/ks/+SOxKMO5nBhLumbiigQ3Ok+Mu629wleAr+Fi2nwYGygJ
 kiuhdRklI6nYOw4nLMpOvNz2IiejZdS8xKRXysQYHhJ0GWvtAGq8eKae1IZSxEqFU1OLDzO70ul
 Ob+A2SuAEJzRI/nFdtj/YTqhVWbxKb5dd/nRFOjTfwHCtW3NUmNaowC4cfZQ1udTELR887m3Gee
 I+XF+VSNJzgz1+sTimtZexAvi3xjUj5HWHR3T2AWqZ1b3OB0Z5aFI6Agf/xNWmKXY+mLV0x/n71
 CRQeDctRKQ2yBmJcG6Jbt/pZgJnJqikQ4uEUEzB9VgoZhQXK2HQIAIeMNGt9ugCguZeYB9bxxcO
 dPg9LSyQpI4CgXiJZeWB7WL9KITCCnmIiS6/g10M5RN8dfSGWPP02u1UkiE6QDCjX/UgoNPdcy/
 +U6YmGQxCu+RukgeOajAIZzW2F+T9whCFtfW8I08LonAkddCOiFmw9+UCBqqe+0Koj6888Puv4u
 kVeZ6giNAVxw1A+siP1JqpQ/hmkYTO1Wopx88Z84qLo1/V7yncp03i/+rSRsr24B5t7BuE28s97
 mqUlvRy7MSWPDBw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXwHKdBm+E1Io6
 UYhHEequravmy4NUEt7DY5EjoxmFLV9UUQp1u1TCN6c0LGkPX8/Ux8ptk8saiZK0y9kGd2veq6v
 CBNfXFfUP741JhHqcVqQYGjPd3YQPvg=
X-Proofpoint-ORIG-GUID: CAPcQYducxfi-TmcVMa0MDl1ocVaWOxv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX14BwODnMuHSV
 LGHKCFUIJ/g+xh/uwDmzqx/TOtHqLOtKiOdtmvQAITv1l/c2ll6shmHd6CBW7oRKJYS3daiDaXm
 OGvV8gAbafsYfduIp8tWkrUKUcdELae659sHATiZ/uErPx4aYce6eXcualY0Oq00ZXzUydsirfr
 lCcnZ/HkbC32kU9c3fQKvq30LWbzKq/HedDmpORnnO5Ipnq+NZRhqmhcPET2Eeo5LESpKagN1sZ
 8VBcKBcw0Wwl8E/jYtMtibU0OTruIfUBjGgPbtq0Uh+79O8U2mbBcgTM9qhJXTtk5flb7J+HLvZ
 HcTy9AThLl49L/JpIDoZXSHd80n4fX9Vn0Ytia6LxEcXY+co5lVAbVf678ntaxU53LQzB/WrBuD
 x1czOHw7UscpX2B4PZGQ/0B6S34pkPHd2raa3sdYA8VQwujvMCEuelsHUig4MHScukmwDwmsfEr
 jnmSI2MdipJ2iFNbl7Q==
X-Proofpoint-GUID: CAPcQYducxfi-TmcVMa0MDl1ocVaWOxv
X-Authority-Analysis: v=2.4 cv=AOscPQt4 c=1 sm=1 tr=0 ts=6b1c09be cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=pHbiUuwpOsPiXc960EIA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 adultscore=0 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110057

Document the inline crypto engine used by the UFS controller on the
Qualcomm Seca platform.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 51068bfc7af61b699576737f93817b80574f12bf..b1f2b9c9d06318dfb4eb9ebe5870840e1c55f962 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -27,6 +27,7 @@ properties:
           - qcom,sa8775p-inline-crypto-engine
           - qcom,sc7180-inline-crypto-engine
           - qcom,sc7280-inline-crypto-engine
+          - qcom,seca-inline-crypto-engine
           - qcom,shikra-inline-crypto-engine
           - qcom,sm8150-inline-crypto-engine
           - qcom,sm8350-inline-crypto-engine

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-seca-ice-7bea942b947a

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

