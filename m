Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528659;
	b=cr+1W0sTCBs9xXXqLrb7BeNeKWVpjgFqIwyS/nd23wLTiRdFPtntSuzgzfR3zJbE6uJG
	 0TUb0EIkghClJKGO+wYUwTrCW/3kN1sOKaKclkOh6aHoBgdG1l6osBecsUGVu0Bsdq/sG
	 wfbaw3mIx1jhM0VlooBzUdiKdgSeGl+PqhKQzL+B7p3fqlXMF2GAVINnSj+WbB4tdQQ9m
	 YwZwKuSl1lzDm5sPoxg6d9W7tC3sTo57PyunVydWaT7eUojZ8gtKwPlt5bUdZpMkCJdas
	 2U4i/IkWLTQytAk5hXNu6l/wBErnDd2BQlMtHNzWOqcxX0mQK28neEsj+/G59wHlFhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=84wR613KeQipJEUgnTdW+inO+5dISwGqCq1vXZYNs20=;
	b=J8wzR7mHHLfXL4ThJltReqz0gOrkJivHYyBdx1j65T+XDRovYmILq60tIgvX44Rw7vkM
	 q9PhRuZSK9q5VHTG7Hq4JjTBXj6lrwqzk2LqVUFV0oiSfd+vomI1X0Y9exXXWjPCZqBa+
	 VYnz8u9zbziTCci0fgF4S7C4olftaAZWkeDDx7XhDf3CUp86K2mZMzPtgDQbA6izYmhzw
	 ax69B+DCRTP1vO0vdWLrYxmttMDVDLlX/MhwaSejGhYe5FbZ9VWWc+j9ogaKC9hoE51XD
	 1BYI8bcW1AElSiBhW/TIelenx32eEOPW1BckOSQxpJmoshi87xHrNkGxFzyYzev+Nyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="AjtQW/ry";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q4RCqfb3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740DE606A680
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:30:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 740DE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AjtQW/ry;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Q4RCqfb3
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8mQI1169727
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:30:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=84wR613KeQipJEUgnTdW+i
	nO+5dISwGqCq1vXZYNs20=; b=AjtQW/rySRe5MiL2dsbM2Si2d6VK/6KhjXskHm
	+jZXatOdVed+0CFc6BBlct37jvoeqDUEBJOhEcDobBNUJnmBM2qJ0YDw97VEcoiw
	a0aHDOdHuTuhOfKzNzzuAnYmGY5qoWIaREeuElbh1qh72Mgr2Txh4sb3CInteiiV
	QWfKu0hVu3jqGebsxdrWsWQBJWyIl31xQxThtzqOy0mXu5VpcxzH3VGvUdwsE8ya
	keYq7duDBauFzzRIY3XuZNhzLygTjFHM6fknCbR7U7tkVrWWVrzQDZhqTffio4xY
	uJA94lj4/FtNQdmwnAy5rj56tB/WxhLJ8pJzk0AL7FLOrK4g==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunspw7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 17:30:54 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-947a607ec40so107929985a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797528654; x=1798133454; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=84wR613KeQipJEUgnTdW+inO+5dISwGqCq1vXZYNs20=;
        b=Q4RCqfb36C/nq+r9XiLGhsYPKoKCe0ohI69osdiXP3WI9Duk3lwqmVO8BqDScUG0YG
         s70Vql0+Ero5DD4jtsWKtj/ii/2kcwqhPedZg7zXQZbKhyvB+Pmb2dRht+HBQYW2/oIB
         fgg5DSt5JAobL0d6pfOJj/Ko5lOkISFAcXaQlGjxfu/tALabCiODFWp0XeYEuesy6i/E
         lLp4VHJRfwWBpjeXxx6DBOycY4vHLC4vJyG6E6X9r84c0n0KQZowsMq3Bq5Gnw86OS/F
         kM/nOrVjOyxTLUf9zyXc1z+FW/k0nu66actaFjM/80FS3NStguC27IdBTxmxe6neoD7+
         f7FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528654; x=1798133454;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=84wR613KeQipJEUgnTdW+inO+5dISwGqCq1vXZYNs20=;
        b=XvxTFEtZv+aUmJAJcHAEdyx0D9yUlA81NIjvqjQ2LpxNLuuWMeA5AJl0BC6JKcS68h
         cGzaEX2HG9pGz2uWBtjDSDCtGxtp+f51rO92PpwowPJw6B2hs+WwnegO1ydGMTbZZr4s
         /WjbFmktyEf4l3IWsFK5/auC0NV80cmGf6CZciGNeAwEIHfvQulGqqO/6E+bcqApN4Vp
         sdUznDjeqgP6N4xPHepKcSWRrcIt9/CMXnO33AUKR0PqvBqa3IfilIYuhCBX2O7G2QgE
         eVSDa0oIKSg10T+hPyax1uigQRmUcwrXbykqGDwVDjCO5vhGXVs68C2TgiYScRLQw45n
         R3aA==
X-Gm-Message-State: AB4q+uGGNh8EFKIu1mTRTjWnPmyocbs3VDSjDL0NZcBufM40rWXjt5ZC
	7vjhjFU4t4nRUov/o2gOTOcwP6hQWldm3K446rCygLxXThB4UAbcmVu5S8zukp2Y0gVjhd1Diqf
	qM4NfD2gAsHjVWIY64852gxyy4T4er1au3ap2YcHNywIdyQklZDo9Yr+3AecTw6JjjrhO
X-Gm-Gg: AZFdTZdekN5yzYaIiyCAZR9D+EuTSC4x3vLw92T7r8uR7ApECSAXlzXZUf009rDkY0D
	hwjqe8+2qCBh8Wt6pgWrZBkazi71z2FvNjyGRFd2IdYnGbnVqTKQ9AGJHhlUSkL/mGwER1FbNEF
	ZJUQDqx8Y59Ebu/EO87i283c7f6IkBHY6r2LPZ8vI/YCilzBYVuV8LAOBugheudmXLfRjDrG8CE
	ByF6tmDlPLjwx//LWGtsxKALJoMNrm32gQly2tMS2+YPD8OxrqPP+kbKUxObV+vDcXa7wrs7C5q
	jIDRGe5R1HLZVIUbmI813r2V6Dbjx3KJYewgEDlJTbq53gNn7iLwXcSne2ErDGD3mNhqKgP5v5/
	/kv9uH/YYnDoyspo4e6vI9zzU92XGg+sj+xsxl8Kbp3ufgvSiCTMDcMwe5SL5T3FP7es4wV0lpF
	A/cRIjTqGFX8UnACNSwJzYQIFbIm2JSVFsZW+2dxzA37BrctbPHnYEIX11v4rYgWAACFFGDdvP
X-Received: by 2002:a05:620a:a813:b0:94c:a370:37e6 with SMTP id af79cd13be357-94f11d05073mr372519485a.45.1797528649134;
        Thu, 17 Dec 2026 09:30:49 -0800 (PST)
X-Received: by 2002:a05:620a:a813:b0:94c:a370:37e6 with SMTP id af79cd13be357-94f11d05073mr372460885a.45.1797528644438;
        Thu, 17 Dec 2026 09:30:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bc247a5a84sm2717321fa.7.2026.12.17.09.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:30:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/4] serial/pinctrl: qcom: Fix UART RX pin being stolen
 by the wakeup IRQ
Date: Thu, 17 Dec 2026 19:30:09 +0200
Message-Id: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACEcJGsC/23PQW7DIBAF0KtYrEvkGRuMs+o9qiwAzzRUTZwAt
 lJFuXsh3rRSNkgffR4zd5EoBkpi39xFpDWkMJ9L6N4a4Y/2/EkyTCULbFEDQiejQ+my5HCTpje
 jtp6xNZ0oDy6RyvUT+zhsOS3ui3yuQm0cQ8pz/Hn+tkLtvYRXkK3EEcEzG4Ua3+eUdtfFfvv5d
 NqVQ1R/xb+C+idgEfoRBtLMvVXTC+GxjRjpupS18za3cDaRrKWQ982gzUjKWTMAjayM9tyC5n5
 QYAbubAese+Wmgj1+AeA9JYVLAQAA
X-Change-ID: 20261213-rb2-bt-fix-84896acf2083
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3034;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=x3XEWNWztXw8c7JW9CaNjk9z39p2EuaPehF7+h/fOAY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJBw4JaQTAM+L9SFrHI4rGHgIKDl2y44K0ustV
 hZxWLmflaSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQcOAAKCRCLPIo+Aiko
 1aR4B/0RFRDCWuENMlwqqtto79nilbKCVBsmDklrlba+kag/hAYpXJPpLq4vvK/80yYQRBdbTJb
 31m11lK+Uz+Iz14J4ax44Tk2+NBAkcdyNntdTtrFPe/qP8mneG54Rzeg5IHkejSO0Jg4RLK8LR/
 kCoodRkDOcv3MKbRzTbglkyXN0DkR7mfxAHGlkZRKYsgwn73bMeRVm/NyVmvXKBEO210bFmbsNp
 pyPZ+UQbLviXXoMRTLYnKtXpHEN7D1tSmjYevHq254MqZz6dgFxTavkVlo+8ZIt2oJVrvnNCgP/
 wAUde+0+1958lGPa/oOf8C4Zm17vN8xFM6pzT8u8uNIqsbq4
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX/qxK6ksiaG/e
 8gOMXNuXhwA230yJafgEcQ/eirQxb5wvxJlCRn3OzVG2HKVgQzTkIsznJqq8GUytdbZ649zkrux
 EL5vDrMr/0q6dwhZ4mdWLLB7n8n18jA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2OSBTYWx0ZWRfX+rsCDBHKCfri
 xkujy2lhI83Vx1LWVFbFQCCOAixYJORs2WjUMT03HlFSUR6h5NgQyZr84ZQ31DkDhAng4gjnzlQ
 RBwVoeK2KNb9aLD09JVKU5rIch1FiuF6PqbmpPFad7ft+Zm3EyQJFi9zYK0WZtKv4GE8fxNNcPN
 2bmhYB1jgr3VDLR95XFT6+hVY0cDIdzjjdWCaaCCS2eJTTONMMEhTiVjF5LHT7Yw4BNOhu8883k
 JZOzw1DOfMN+uEM0nujTnIMl4zoZedOKi/U/w0Rmtqa8JZqJ3y6NAr9amViQDZYXCbN36nqWs9I
 BZtbwn2FVwxpVdUDQVo1T6ClLAGD1605bdAJbBJz0Kbqb69Ze+agi5+zidn47BO3qQO1YGuTkpI
 85PKgvUwaBrXUvyhSftdyA1a7AWx1M/P0U2bj2xrwKevBXbTEqCP7A5h4eKUfvNwEKAhi2qszst
 zvEJE05mBwi/iRmiZnw==
X-Proofpoint-GUID: 7n8Ny5TXGVgD58ZiKmrpxUJpn38K7OAj
X-Proofpoint-ORIG-GUID: 7n8Ny5TXGVgD58ZiKmrpxUJpn38K7OAj
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b241c4e cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=ag1SF4gXAAAA:8 a=VwQbUJbxAAAA:8 a=87GbnC0rgiEDriOnYxkA:9
 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22 a=FO4_E8m0qiDe52t0p3_H:22
 a=Yupwre4RP9_Eg_Bd0iYG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170069

Bluetooth fails to initialize during boot on Qualcomm RB2. Qualcomm RB1
and RB3 Gen2 are also affected, but recover on the first retry. Requesting
the UART wakeup IRQ silently muxes the RX pin to GPIO, leaving the UART
deaf until the next runtime suspend.

This is the second time RB2 has been broken by this, so in addition to
fixing the GENI driver, make pinctrl-msm warn about such requests. In a
few releases, once the remaining users are fixed, it should be possible to
reject them.

Shikra is the only platform which has the wakeup IRQ without a sleep
state. Its uart2 isn't enabled on any board yet, but fix it too, along
with the wakeup IRQ trigger type.

The patches can go in through their respective trees, but without the
first one the second one triggers warnings on all platforms which use the
GENI UART wakeup IRQ.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Skip the wakeup IRQ if there is no sleep pinctrl state (Sashiko)
- Count pinctrl claims instead of clearing the flag in .free (Sashiko)
- Don't drop the claim when a GPIO is released (Sashiko)
- Add the shikra uart2 sleep state and fix its wakeup IRQ type
- Rebased on next-20261216
- Link to v2: https://patch.msgid.link/20261215-rb2-bt-fix-v2-0-4917e6ff4a5d@oss.qualcomm.com

Changes in v2:
- Track function-muxed pins in the driver, fixing the race with pinctrl
  (Sashiko)
- Link to v1: https://patch.msgid.link/20261213-rb2-bt-fix-v1-0-2921cff85262@oss.qualcomm.com

To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Jiri Slaby <jirislaby@kernel.org>
To: Praveen Talari <praveen.talari@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>
To: Bjorn Andersson <andersson@kernel.org>
To: Linus Walleij <linusw@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Komal Bajaj <komal.bajaj@oss.qualcomm.com>
To: Xueyao An <xueyao.an@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: linux-serial@vger.kernel.org
Cc: linux-gpio@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Dmitry Baryshkov (4):
      serial: qcom-geni: Select the sleep state before requesting the wakeup IRQ
      pinctrl: qcom: Warn if requesting an IRQ remuxes the pin
      arm64: dts: qcom: shikra: Add the uart2 sleep state
      arm64: dts: qcom: shikra: Trigger the uart2 wakeup IRQ on a falling edge

 arch/arm64/boot/dts/qcom/shikra.dtsi  | 35 +++++++++++++-
 drivers/pinctrl/qcom/pinctrl-msm.c    | 87 ++++++++++++++++++++++++++++-------
 drivers/tty/serial/qcom_geni_serial.c | 13 ++++++
 3 files changed, 116 insertions(+), 19 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261213-rb2-bt-fix-84896acf2083

Best regards,
--  
With best wishes
Dmitry

