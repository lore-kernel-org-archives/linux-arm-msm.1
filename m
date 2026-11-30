Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046420;
	b=4LFgOky6ZqacDTImgDQazkz/NsC/n0udntr1hG1Bc6zVel9Y2rPdN1mbXDKHNeXdFTzP
	 xNdEy8Rdjn63e0rLEbP/i/YlIRi2fbF1SLlegv2hJNkYOd02DWNAKx+jdBwEIkEqsfOK9
	 AfPhAvPfsOxIknCD9cHyFIr8C44ytcN8L/alin1Nshg4jbV77sK36xM46SvUMP/NHlkxD
	 KZJPZd92zTdFUDqHWJ7oYyCkB4WnfPbR2EjurJCLoZ6coKpUXDubFAez92QmblCM5Gbxx
	 +9l1tt5soEN6iW6CkWh1id45IpUZWsTgQmKwa7LLUjPQZtfNznryZxBdNca6tdYWSrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
	b=4Ioo88fUdH7UwcDR0FPQI7A83Wdh9n0FyB8ZnZJ+1czvvr0AyrD+XukJ6koepb3geZ/d
	 hpyDpxk6YIbKtk/fWOJkH6tVJL/lpHPWGauCbR82BamhdrnTZ4lh7LeoG7wCS3KoLdQy1
	 YzycQwNxusY6qaPsDu8HaY4PGEh99uAYdRrwu9Hb3hh5ymdMsn+aU6dnTz2rhFalxYzgf
	 H4kGVz0cIAFFuWZU9ax7UmtYpcPAc593dj+36OwFm0aoGtwwjQ02eqFuTgfwm8TjDqmpn
	 Oo/DCU1DJKk6XSaUbkaXvqXVcPAJOW4WHdg2Orh6XC8iw5Fuzz7oFZwxXdaPr3/Bn3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05hhJVEf;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0B3606A690
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF0B3606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=05hhJVEf
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4cb6834eaaso827722166b.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046418; x=1796651218; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
        b=05hhJVEfwBl4Qrrap2EMbqdlq8aEwepVNlq3yBoO2i9OgmclPUIiifyboiBkXj5fHT
         5JAW/ViaDa2VDZkUzvKJm2o3MgNLAYv280U5fes7aJacvn0ASX6i+IuOnnjejFIfMMv8
         3GabuSW72nW6GwxKPNOGBPcoKtoMdszFq7GcOSTOX7XPZUfZ9sZk9QFSGR0FsHmOdaeW
         9xB8YBqaHmXOdRvP4F01H7sLmxDWr1iW+lwTkMljtBewT8iVrH+tWREZ6FrxLbCR2iYW
         Xc5iiYBZdRNXKzxF+SAtWMv8Tl78+Van4zHd+sE0uO7ZuGNRaskfEjuKwIsvH+o29pcd
         vI5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046418; x=1796651218;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ZKraDRr1i3pFiLzoYIEWaHhHBRYyhj/gKsvyx4GUpo=;
        b=2dmSPF6TYw6rpPPPrTE6ka1uJ178XqdDbl+9NVQhiYa42ZATJLLBtRY6smb3S5tMlm
         bsCpGVyOPbmbbBLu0TfJVD6/xUDXO7gpOaRPvuiDAcjHfsuHU5WeefvZGrS9qzcY22Ck
         0yY7Z9U1f9lZszyUYgPM8mhKUUucLhIRNPqsxtimR5d8KdJQhy5WMjYPaw+CLM0KMNpu
         s6XCWy/jKw2l40TosV+I6WtH9FK3YplmsKd3ZHn3q5nqdRFRA2N7OM6FtaNahGpMXzz5
         5tFpmMP9s/WNGRi1Yz5NWs71AqCHr2WRV0+frZV+LlenI/sv71tlN12ei4aW5A178Pnn
         iMvw==
X-Gm-Message-State: APuU4Z+U613XBNfyPDlPtR97FdAwzN522FZo5eN2fhHppkSFamznfUGa
	PYW6Y833CRceH+kvEUwnWY7zNlEokRYp2xSWDuJEKXdaATuc3ZUtXrRj
X-Gm-Gg: AZFdTZcZsGtqVURjZ59E4b4VoNtjn2ErEzXjwkwL/5OVO6FVb6ouwKEMjuj8veXbCVp
	HdwY0gH3depKoUwpaoiwEse7UddeybWdgJtjQVEKl6NWXJ1CxkjgKx3hPxoW60h2rjqUNMZ+M5d
	orZqEMJRXCOG46jPzV7+QiGEr3KkPmlX9FksAGKJKDjofthdScL8BuQAZ/Df2fJGNu7pmjelbZU
	D3POFLUri2/VltSVYoXCBN1NVhZUbGCb/iE3eI0hscN2Gw+yzxzgblkZcWqzrgiFH7IU3FemLL/
	n3oYBYg1Ggm166ZOg4IcRqGdznDZ8johz8n9k8yRs4N/QpqXxGf2bbABM36n/RqY7jzTFo6mg7f
	XQczE+52Z8rILcrd4/g0aNFZDcbiQFR4GkuRVvb+VgSo4wxcXEpOl/n27//F0W4xeCRCxZWb9S/
	ID3ovoVcfJuwyDHU5sj7A2z7XcRbrL3yrL6gGeGX25TChlNnBDHFaUF0JQaibqjTRtOnqyRfhnt
	VNFI3BuG1zoslsPTW6QdwZ+IUCwKxaO4YKdpZQXxG8R9HS9GenNHlL0sO6hSoZrRKJxteImRfMs
	jxYHPMWPd6Mn7EyTB1OKcZfet0+dHTWbKhOnMg==
X-Received: by 2002:a17:907:3f0d:b0:c52:11d5:d528 with SMTP id a640c23a62f3a-c5211d5d579mr200141966b.39.1796046418277;
        Mon, 30 Nov 2026 05:46:58 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:57 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:22 +0000
Subject: [PATCH v4 08/12] dt-bindings: firmware: qcom,scm: Document
 Halliday SCM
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
Message-Id: <20261130-halliday-dts-v4-8-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1106;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=OQO+LwEeY64jVYcmV4r5bBUUpcSQt6/n4JPVT4Z/sxw=;
 b=2dGOjP0yAnzCub1ul+PEcSVj/RAuvhsNHgVT/nZ7U3g4RAybqURd/nrxS9VgkdglP8rSiT6GB
 gmycYrHLYBMBIxoo0dLXlqAPcAvCVVHmbSKc/duSNRZ5ggmiyPJeRPs
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Document the SCM on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/firmware/qcom,scm.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
index 40a267c54b00..fb3da66443ed 100644
--- a/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
+++ b/Documentation/devicetree/bindings/firmware/qcom,scm.yaml
@@ -25,6 +25,7 @@ properties:
           - qcom,scm-apq8084
           - qcom,scm-eliza
           - qcom,scm-glymur
+          - qcom,scm-halliday
           - qcom,scm-hawi
           - qcom,scm-ipq4019
           - qcom,scm-ipq5018
@@ -225,6 +226,7 @@ allOf:
             contains:
               enum:
                 - qcom,scm-eliza
+                - qcom,scm-halliday
                 - qcom,scm-hawi
                 - qcom,scm-kaanapali
                 - qcom,scm-maili

-- 
2.55.0

