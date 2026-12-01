Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140897;
	b=yFBOMjRcOsRBXDtFUSINlEz9BsgrqbyfijTy3NAo7Px96jCrKnGFvtK3+ilhg33qkXBZ
	 SG7b2v/FSeiJ17sHPLFWXcFgUZxsN5EdUu9WcqF6oKxDV8eS1MMGxDvi7Xu51dCLcc9cS
	 ICyL7vlDoPUVmrEfSq5WW0zfFOMN7aAeSqsXFc9lAihljxQsiAUIRiJq8S+1UIuVyEeA7
	 so4nF6oDi/x/SSb9NI8NdfMtftj2tZrbZseb8hrayFi1xxeXBFGPdVUk9XshqoRKmL5tl
	 evswCT207CEPB0YsW76vL5FlPAPTRzqRTELShr4EVlMC6KKizKxdTY+1aOtjpVqfADQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=vw9pCgtF+/WiT2FY+5kJvLbLmyaVzzvKtt4LnDJusIY=;
	b=oFpo3mobNHPMeNxgm2API0Q4a+ReWONPgXfK8C78Pj/5+dyfkCc96cNbzUq+CPXKoD8X
	 NotIQlqOU1Pp0C7PIvih3x9NSRK4US7HPYpaoZtI+XNQz1kBaXeLpVBFuQ+CZHx89AAeg
	 ZB29YX72K//+/nuatWblyGXiDjpKxXuKomjq3VnFRsdthqpNNfsJpocBJISEn//8zhU8Q
	 hRs9QnpmLddKE5fbEvrCCKvdBBc8bgPcnEYQr26+IGv2D5ZYABHnoxR+z7nbKUE7Kc6Ul
	 wtNStSzekbxAVc5TEGrDtciba2btWekBELaMbyhdZk42Su9GW1MWfw4x9AwxXWdx91w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=M+qfHQ5I;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18319606A32A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 16:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18319606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=M+qfHQ5I
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso17162604a12.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 08:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1796140895; x=1796745695; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vw9pCgtF+/WiT2FY+5kJvLbLmyaVzzvKtt4LnDJusIY=;
        b=M+qfHQ5IUhTHUDE1Iiys2chP1jxkH7vkOfsK63daRCDB5gEYxB8orx+S65YsmGZXov
         KMjaRhxnnkWDInvcE/+1NKupPuM+SE09MU0D4FGkIUse8TBlo24n2wL6zJta64nmtFgL
         KP3M5UXQgLc7dT+bz3QPjaQ3ajvx6C6j9M+ogN3m8GsBA5jikGTaW1WAEyFWX4QZ9s/4
         N0HNswA7bDAg5VkTC2HthSL1CyEPbtEe21Q6CT4VtwytEzCCvMY3AD2+HPTcOH9qfn3s
         tPFSarwg56fQkCu3Ed8BBol/TfPJStyzCgk1HHNnIC8aflcvI20ctLouHLdtEbi8hViE
         IFWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140895; x=1796745695;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vw9pCgtF+/WiT2FY+5kJvLbLmyaVzzvKtt4LnDJusIY=;
        b=jBXLqCiITVooMUE1nhzQ0S4bEPh5o2hZqnNIEryTN0KFAJX1dcPog94ytnBKSO/C8w
         fTPtHGvPSCmdveIH9W48QOOaP7i65VyMFr6wJgEMGlACIEAop/VngwgKTlBpNiyegHfI
         KIQfRPqoOHusHKEwwsKw2d8LlechnF1VEudM0FAQflbtCwf03fW6OE/mGmSx8DXhB3xK
         b/QU8u/uOTIVGtHOJsu5GL6RHnij4Kksmfd0c7rPqUVUU8DEu1F8BgOEDjksROxANVtk
         EyG3+T5ofYjq6qNHA5yQcC1jH7p2/K8D2fNh5cOnnj1527lkFzt9d0KeRWZidm2OhT/+
         FaMQ==
X-Forwarded-Encrypted: i=1; AL+hErEMxA8+LWJb46QdxHytZ9KgBuA/N7+83sUKzY4eiPopRktEZNCzi23gvYyqONqy8LDHpsEJOWT2humCrjSC@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZDlW9FDgY2pF7j6HfZXzp6RIHxsoB/Q0uXxDPqaViRrJaDpdc
	6m4Hl3fRoOYjw91aY1AdQ58P12hBZZFhUcHIBkH+YDm3OzWcpsgbnKOOGoq/XRrPVdE=
X-Gm-Gg: AZFdTZc24Vu7MnXRXGZo2txrUIS5I3yw6y1GZ2lv4XCNWZuqzz8e7dKTl/MRJUSByiZ
	CHc0aB2R3fe7mj5D8i8q6UiBpqxoPA0g6GbYnsEQLDwNENFmoPsGmuLAmtgfAL8Cg+egzJyuYBo
	IKJ/Xf7c3O4ad78x6sBqoTBNpY6AY1Quf0BGwoNkAcq2U6jr+Nf1Gw6PitU5V0kgeR/ZGidsczo
	sFYBQdMWKX+2wlNGiDIg6TIFHWhf5QWmlNgdES9cGH74TdDRC9JKlNwepNRjMeXt2ocxrX9iBCK
	sxZKoGSl3SkUDXq/RbknVmZvWx2qPWdItMDg0XJrzhcAyXnLJ7ivcMvs0YQfdT/ItA6F0R7VGvg
	FwfUSEn7M2O2hvQ2ZLofDLb/OK9SukooRvvmsaStJ6a3oxMFnr3KzIozHi6vGrsIXmSg0zwobfk
	h3Zy0fA5eeopb09lXR7xSRQcDW+dXWEJuvXVki8lG3BH3kFLG5nrX0Zv/sqCseiOkfzX4miViPI
	33TGzuy2vNL57U+Q35y9iq3gdxGwiDx+nHrK8snyYIn7LYEZvIsBfgcsLcrv/QfJnGp6dF9fiDv
	H8Bm5+q6HXaoDIlSrtYG8kYqWwc8YwDGiiu3a/329razcDXQJS6OK9oeaxskg+cmmBrm0knmISu
	sVTsbFVI=
X-Received: by 2002:a05:6402:4447:b0:6b8:6f17:5a44 with SMTP id 4fb4d7f45d1cf-6ba37eadbefmr25548446a12.24.1796140895149;
        Tue, 01 Dec 2026 08:01:35 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370e8ad0sm15395305a12.18.2026.12.01.08.01.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:01:34 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH v2 0/2] Fix swapped CSI*PHY & CSI*PHYTIMER clocks for
 SM8650 CAMSS
Date: Tue, 01 Dec 2026 17:01:17 +0100
Message-Id: <20261201-sm8650-camss-clocks-v2-0-aa78a823751b@fairphone.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf4XM2pq2PERX/odhMdRBRi0lHSQaw
 r8LuHd5knPPnUAoMgmckgkijSwcugXsLgHXYncjxdeFwWpbGKuNEl8WuVYOvYhyz+AeonJCOtZ
 IWY0NLMs+UsPvrXqpfiyv+k5uWFOr0bIMIX6229Gs3v+H0SijbKp1pssUy0NxbpBj34aO9i54q
 OZ5/gI5hbB/zAAAAA==
X-Change-ID: 20261201-sm8650-camss-clocks-5eae9bae4baf
To: Bryan O'Donoghue <bod@kernel.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796140894; l=882;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=SA2/goEtNIDYA0HQl9EWul/Q8KQoKvtQzsgrTI5XXdw=;
 b=ArPCfxdZlx+P33fWy9BVB+7aTOh6r8J05scg3Lqh4HDOI+OuMoxR0EFaq8x919JjUvJWLtf01
 3+UBowljOegCzy+t8quRUe5QYEjYQGJz18KuOvcowz5S4xEoSiNi+Fn
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Just a small fix in the dt-bindings example and sm8650.dtsi

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Changes in v2:
- Add patch to also fix up dt-bindings example (Vladimir)
- Pick up tags
- Link to v1: https://patch.msgid.link/20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com

---
Luca Weiss (2):
      dt-bindings: media: qcom,sm8650-camss: Fix swapped clocks in example
      arm64: dts: qcom: sm8650: Fix swapped CSI*PHY & CSI*PHYTIMER clocks

 Documentation/devicetree/bindings/media/qcom,sm8650-camss.yaml | 10 +++++-----
 arch/arm64/boot/dts/qcom/sm8650.dtsi                           | 10 +++++-----
 2 files changed, 10 insertions(+), 10 deletions(-)
---
base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
change-id: 20261201-sm8650-camss-clocks-5eae9bae4baf

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

