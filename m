Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796841133;
	b=tEBxte6i2F+tl1Ho9nV4XdF33+N9vbzBuSYVJa8XhMEappqBG0tUZdCj3a0JlGFr2ppo
	 zK4WeqoFZ5qrIuzEslBukam4n4jVfSzBT0VXbme0YWE9Jb/XwxHaIolq6T4Uy1knP5SRY
	 K2Kacgq2+Dn6cDdYrkC5/EfYQyQLdbJrUbCXCwrzhQAwiHbnG9YABm7t8n6+M5MoBhYui
	 AwwC77qS5TJ1B8YGH7VryHPVabuhpbuW4WmpFzXCAXFCZV2dPvOUsPNuYLK0oxOdocIwO
	 bOIKoggPGhdTC29mt5PBwOw9BxQZdwulq487Xx3fg1GLsPboNtLlqqjj5uUz48NvWUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841133;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=S6OjFC7jagKzr/D2S5kM3sCnhoU+VyfrAb9wtFjc0LY=;
	b=AZfHZ9ZhEr4Akg9fr604SKdgX0KVuvzDNqic0m1BMWYtbpyvWry06K6o3Bs0gGVLpHQw
	 x2QOSwDr3AQmlVNIZQQZ4dKluFUCGU1qr3wGcjlL+PN/j114cNdRN26pDjPfXDaPurAq9
	 JzgxzHuf4Ac4T9Nl+2fe9cc1P7AG4ZfaOTQEbNn0o1FdGOlWOOfK0VzSrkKNd37kuItii
	 HlZVi5LfAfIEYv6ussfk8p31gd0L41Gp5uuRoYArOHFxEVKDSDhNIvJ9xuD/nZmf6mcYS
	 kVE3bsmkFoeNdeqGSIqMU2+MwuDqhcqw+T97oCaimhysoJ4aMTLUG67gZAl6Kddcn+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtEZZ2fT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LWVqLTGy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 926FE606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 18:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 926FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtEZZ2fT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LWVqLTGy
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FlMSK3088186
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 18:32:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=S6OjFC7jagKzr/D2S5kM3s
	CnhoU+VyfrAb9wtFjc0LY=; b=DtEZZ2fTv/VowBJPasj9Js0aOFkKJkfYCo1thg
	ti8+QTTnS9/oVoY35doysJkisoHkJ/X5XNXZhDWLbddtq2evA5stMNN96dZMI73o
	sbb8lJOuuvIy/Qm7M5e+HsFTfweE7BYvG+8kietEL2IitJ6Aip8IBKmO0ifT0GRs
	ZYiC3nMCT/UTS6WH87RoOHchy9P4jHZsEVEk89nw+njUKdSWWVUZmcQdYIfWt7+Z
	GfDIiT8+3mbZy/BPhIi6ginyiIeM2YPIjDy6cGmOmEWQ4gcuOs8v2RzObdLkXooZ
	gacQLiFGc2uvzoJj7Xb+9IljQATLG469ugKOAbSr9gxb8azg==
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173ua84-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 18:32:01 +0000 (GMT)
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4566537e644so1289296fac.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 10:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796841121; x=1797445921; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S6OjFC7jagKzr/D2S5kM3sCnhoU+VyfrAb9wtFjc0LY=;
        b=LWVqLTGywJrtNa5cufGfTMUV5eqrlnLn5diiEN/2Hi03Kx+V8WF/TaligXfqeyLLXc
         csiQXu0H2U5mRyofxlOFfyNiNB17TDw670Fv7ASmOfY5cqf2YFeyVe+CZNAY3G9NmCp+
         hyx9U45v5FVvUuTMWjU1gBKQLv5HFrrcdcQwLNRQhUN7q6mKwLz8csBmorhU8cqoPxvm
         6fzU+FXlEb4ydvnFzgaw7qORbya2BTyvwUwC6V/VMOU1zRJQBscWT5t6kMzo3TNjYNxE
         adj6ZQfpRf3FJHrBBTOcyXUnP+7nGXphkPfO8Zl+unT0+ftGBWq7bkgqTxwisNxdphXk
         C8FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841121; x=1797445921;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=S6OjFC7jagKzr/D2S5kM3sCnhoU+VyfrAb9wtFjc0LY=;
        b=tL1LfA0RjAWBeYZ/ynwQ2oyuqbMhahZAI9EqL3gJsgiOTD9xZcb2+o0a24RuZL+JcN
         5vQopSvstds8iaIx9LEJZLShtIcC4voy28kcJbktz+P5e753lHkjYhbxWaCuPfffrLcE
         PAypnYkYZZ0w9ubg3RvFIBlpsdRGf3GEbZ8Bu11zkR5akRtCEC/Imb6U4+H9czTXvnOE
         6m+YJDqVaSSAcJralxBJvCV/PEQHizczE6tcFtm1O6Y4wyVR9xPv2oXcoBtj3uDp5A+J
         CAbwHRN7dIa2bRjcfKtcttigNC+gt5brABnwizDA+c8FuYMAHo3rji1ToDRigJe5RZmi
         3mdA==
X-Gm-Message-State: APuU4Z/RKD/JNOwV+RdUdT2KSp1kVbY7PmwcXcyiVuffwnpvxqVpCprO
	8IRyvpAIldpddPa1GpH2kGcqeYJkdJIkxV43yarN2GI39cu/S1VKmy7y4QCsU+iXc3BTYYGjT02
	GMQ6fooG/g6vg40GG2AYa1zs5I2kyF882Sd0W9hbxKsmHkEuMGGtQl2tQ03CZtz861ln7
X-Gm-Gg: AZFdTZd6dBpvWEK1jO2bg7caf3RGgnnDMehx8o5WP+4e3Ow03PpSoEbNDJQCY4LqXEd
	utcyEUQoZv43f5C+HmNS3tLtfEp06/qXGP1ZHAu7kZURrb93/I58EOzKUVeJ+0mVl7REusCWk8m
	Sh2kqukfSzdO32cMXertdniVgjUISEtKampfsKBFrXWD6F5jx/LUEWN788jKyjWeyrn0PB7wqGn
	j5YTa1JFlDWA55HiGtBPg7EolFQDTqohS0JbX+OLPO1qGp18p4j5fRQLXc+psv9P2AmmjXpXRdu
	Ub328OpJDIAKTU51eWV9/cl7fTzST9Nc5HeNpRbd4bgUm9b/Oeg3Qow5jtw4jF7gpdVdTL7a9S0
	M89mtBZOyPpPdT+fbQxj55kqCqG7Rc1Tt29Xoukjk29+Sg5aAx0Dmk7kQp8ltvXDTidTzRw==
X-Received: by 2002:a05:6870:700d:b0:4bc:97d1:dfd5 with SMTP id 586e51a60fabf-4f515c2b19cmr2514271fac.57.1796841120856;
        Wed, 09 Dec 2026 10:32:00 -0800 (PST)
X-Received: by 2002:a05:6870:700d:b0:4bc:97d1:dfd5 with SMTP id 586e51a60fabf-4f515c2b19cmr2514239fac.57.1796841120350;
        Wed, 09 Dec 2026 10:32:00 -0800 (PST)
Received: from [172.17.0.1] ([104.57.184.186])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1038851sm2475926fac.12.2026.12.09.10.31.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:31:59 -0800 (PST)
From: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:31:58 -0600
Subject: [PATCH] dt-bindings: usb: cypress,cypd4226: Allow pinctrl
 properties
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
Message-Id: <20261209-cypd4226-v1-1-cd2e994d438d@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNL3eTKghQTIyMz3WRDM8PUZGNTUxMTcyWg8oKi1LTMCrBR0bEQfnF
 pUlZqcglIv1JtLQCkJQ7YbAAAAA==
X-Change-ID: 20261209-cypd4226-c161ec355447
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Wayne Chang <waynec@nvidia.com>,
        Akash Kumar <akash.kumar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, Conor Dooley <conor.dooley@microchip.com>,
        linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        kernel test robot <lkp@intel.com>,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1954;
 i=bjorn.andersson@oss.qualcomm.com; h=from:subject:message-id;
 bh=LGMtVqTfOiEDpeadSEUIBCCswn5S89zrshduqYLdZFE=;
 b=owEBgwJ8/ZANAwAKAQsfOT8Nma3FAcsmYgBrGZ6f5VRNrYfX+DaGchf2fZwMKTwMUmTIkKm1m
 ZGQjHF21naJAkkEAAEKADMWIQQF3gPMXzXqTwlm1SULHzk/DZmtxQUCaxmenxUcYW5kZXJzc29u
 QGtlcm5lbC5vcmcACgkQCx85Pw2ZrcUE5BAA2nRD6PUIvnU++OFPfK4lgoMvmdtjmBK0tZML3Hu
 4yuZSGBnnlEXLKh7Fj6aqD3O0iSUByhJE/EgvMoYVrNQtljO8GuYF11lxxksnK+oN4gCnh1zmqR
 GF1a9jUpV6CffBLOMClO3BnNcjEpUF8/afO8do/AP2it1u1gn2hnTWgGv/rrdEKu8FMYJjWu1qf
 +e2ngoz+jB9eTBT0WpLQqwd6lCQv8iFaJXfYh5ZsxSpUn1f5vAWilmR9McQ/UG6YHKBV1GAvnTA
 k447G39f+/aWy4rjTCV+/7+sEC4iRCCXFOLDONm9fI4NVq7HbVKGSOfobnU+DwJploGh+bPufqt
 4x038oj6clvDHn+/9cYi51ghwUVIYi2Q2k/KN/AzIdPja+1us3tVFhi6Tz4tWKC5IZGu6Is4+nf
 9Tn3POzIKmkqQe0cQrvwxt7fIyJN7am/qIrgx5UsR6UfoMJGwOVlZa6b0c4iR0590wHx/rpkYhG
 2UYrNGvdyaaKnSpkzg2XM5vqypcz2JRJKNIMPIsW0IXL9RWX33VbABMium3ph90bHPPszdogv3c
 +uCruGWdi1bkP25L/0sc6KRNHF25IDVKwjoSFkfqlOLBrBodHdES9RXlaE+cmXWE/cA9z06qm9w
 9vJSoVDmFGv7i8vB7SHGHQWJMOTsWIS5ToOF9yqGSuwg=
X-Developer-Key: i=bjorn.andersson@oss.qualcomm.com; a=openpgp;
 fpr=05DE03CC5F35EA4F0966D5250B1F393F0D99ADC5
X-Proofpoint-GUID: -1qwEd0L4tp82SoJIilpJMhvzXoUx7CF
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b199ea1 cx=c_pps
 a=Z3eh007fzM5o9awBa1HkYQ==:117 a=DaeiM5VmU20ml6RIjrOvYw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8 a=04zAYPQ4uGybO6ZsyMoA:9
 a=QEXdDO2ut3YA:10 a=eBU8X_Hb5SQ8N-bgNfv4:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfXwAq4eZthqtBx
 8fbvaFAn3RdfigMH5D1AmD0vZpABFfHa+hh01eGZDtZBKTbBCAERCGyV4A/NjODmjMKrx81ovQQ
 3Ao2zIXM5H68uuSTuqIyAyjtLdt2P6Q=
X-Proofpoint-ORIG-GUID: -1qwEd0L4tp82SoJIilpJMhvzXoUx7CF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfX/odctuuo8WIh
 KLG/ACMEswWWZwTMiicMl3dXXkmsPLpNOohaGR8UoXZw5TlASwtkag5f7iyXUR241c43wnpeKP+
 RApRGoWdnP1PqqT3xv6v8FU4sdb3swQgosi2oZVZb7lfA92sUTFSWfGeYoZTCg5LGwOkRMUknPd
 h5oGj+BwrYzum7CRtAtJtpwux2zxVAb8MCxhyIz+1/XE527puK4Tcai1wqfNaSHQhE00aXZETNP
 xU2rHne171oqBgv45S64C/3KpV04NrjPP3ZA7XXJgbO0uWf2gYOzgA18L5nx3H7Oc2zfUxIS//T
 UXYcRdPfo+CNmd67TFA5RGCNLp8ExHdK7YfXzCDwvPVZASdJDHxOs7EL/z5+5adof/KVj6TNvT5
 n7n1bCSmVhankBg6WGdoG7KtzsmV6PbTQBG+RWW2z000fdhui7/l1vzx4cnkr9LKi/DMJ4j7JYs
 4Hq283Z0BmGECYHP+qw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090069

The CYPD4226 binding forbids pinctrl properties, causing dtbs_check
to report "False schema does not allow" for the Arduino Monza
controller node. That node uses its default pinctrl state to
configure the host interrupt GPIO.

Drop the CYPD4226-specific prohibitions and the explicit pinctrl
declarations. Let the generic pinctrl consumer schema validate these
properties for all three compatibles.

Fixes: a11d61551ae9 ("dt-bindings: usb: cypress,cypd4226: Add cypd6129/cypd6229 support")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/r/202610151448.T0qpz4x8-lkp@intel.com/
Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml b/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml
index d923ef82ecfa..3bcd134ffcf9 100644
--- a/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml
+++ b/Documentation/devicetree/bindings/usb/cypress,cypd4226.yaml
@@ -46,15 +46,6 @@ properties:
       - "nvidia,gpu" for the NVIDIA RTX product series
       - "nvidia,jetson-agx-xavier" for the NVIDIA Jetson product series
 
-  pinctrl-0: true
-  pinctrl-1: true
-
-  pinctrl-names:
-    minItems: 1
-    items:
-      - const: default
-      - const: sleep
-
   wakeup-source:
     description: enable IRQ remote wakeup, see power/wakeup-source.txt
     type: boolean
@@ -86,9 +77,6 @@ allOf:
       properties:
         reg:
           const: 0x08
-        pinctrl-0: false
-        pinctrl-1: false
-        pinctrl-names: false
         wakeup-source: false
     else:
       properties:

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261209-cypd4226-c161ec355447

Best regards,
--  
Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>

