Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.204.71.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797186429;
	b=UWikndwRTtEi4ohaYTfjCwFxeTrgs7vAv7qt5U+u4hPTXF2rKVknQHohSLnQnRG8bfrd
	 mx1J4L3Tgm4wbQc0Io5BvLKkpsQ656i36omJpHtOx0AbZNcnY5qBtEy0uMKpslPN57VDs
	 ZrxWYxF+E19yBXQECTO01YRYZsWC8olbR4n9/Eb0Uww1VboJbCgV+WL3q2f++cowcKNRI
	 W/XkcBT4vWzM77TpFhN8Qk7B89kSoDZUgpncOt3RC1d5/JsyEgAx+HmrxhZr1kZs23cmQ
	 s11Gq7qckOpVJTbfWyhjY0yVHMRDPhbgOT0BiEbfgv0ubXKobgchZInh+rEP+wjQ6uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797186429;
	h=DMARC-Filter:Received:X-SECURESERVER-ACCT:x-originating-ip:
	 X-CMAE-Analysis:Received:DKIM-Signature:Received-SPF:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=3avEsvgdj5BGFMAKTDkM183KQ8zmpLaZvFtJ8f4hHd8=;
	b=JH7d4tWyw7b+mjbgwVgp7jO9rUy+Pie6i42w8YLeNjbYo1O551pWspA/uVv+f4Ae1id5
	 BoHm6jAdtyG9V43c5bMksGE2v7KD0/43qEm+O3bAi/m9idJd9q1RdSSnW0CSDCSGiinPG
	 Mkl0B+ZN7pjZ3ZYmtxo3EcfbqSY1G9IZnMNRYwVO1O6CRgXMUTKbNsXF5DRit5jhIjG8/
	 GZEiBeeyl2CDSVmm2uNLPn4Sdi/7DJyt9ha2NmUxBmwIdcqZam3Nb2/iAmvB16t7J1PWp
	 ZPCUrrnbHcvdB5luh0+Na5Ge1TTkavpzx3xKtfC6yMSDkp7sb1D3B9BB0s8YMktQPDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mowerk.net;
	spf=none smtp.mailfrom=mowerk.net;
	arc=none smtp.remote-ip=92.204.71.233
Received: from sxb1nlsmtp02-04.prod.sxb1.secureserver.net (sxb1nlsmtp02-04.prod.sxb1.secureserver.net [92.204.71.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0D1606A329
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 18:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF0D1606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mowerk.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mowerk.net
Received: from 64.189.205.92.host.secureserver.net ([92.205.189.64])
	by : HOSTING RELAY : with ESMTPS
	id coGlxm1jSJO5bcoGmx6vhn; Sun, 13 Dec 2026 18:26:00 +0000
X-SECURESERVER-ACCT: 92.205.189.64
X-CMAE-Analysis: v=2.4 cv=fKOsTpae c=1 sm=1 tr=0 ts=6b1ee338
 a=CBZFPsu8XN3xZqRUUnmjPA==:117 a=CBZFPsu8XN3xZqRUUnmjPA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=hmkcLg2-ik4A:10
 a=-38Avk4fAAAA:8 a=9fVr3jMQTokLL34rmmIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=qEJGOrSQMkVTVZfT2C9t:22
Received: from mo-e15-eos.fritz.box (p54b43e1f.dip0.t-ipconnect.de [84.180.62.31])
	by 64.189.205.92.host.secureserver.net (Postfix) with ESMTPSA id 3C292DED;
	Sun, 13 Dec 2026 18:25:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mowerk.net;
	s=default; t=1797186359;
	bh=3avEsvgdj5BGFMAKTDkM183KQ8zmpLaZvFtJ8f4hHd8=; h=From:To:Subject;
	b=V76yFgyX6f0AFLl/2Lsafy/DTHSjDYEkZ1OKfochrxQnZZvonWR7gYjjGnaa2WBDW
	 sXCVgpDjCVFoHzCAf9+S35yHx674s3gmjnO5NK6fFbRgQORx1kbehS7PhnfMA/XpeR
	 CDA39nml5X5Qon/jEi9LNutl5zI/herzgruyWfI7fY7Z88ZsQEZDRkocBU9P6Tb01I
	 +tHm8/7yF1ywA/zy5d0YsLij6WZaShQxmZY+n6p8qjCrCCRJ1kxlTT5t+7bBYfc78Y
	 8IWCJfhc0pssK0102B6zHaISpjAZqBFff6W4OVUIm0BryFenuJ9QiFx6dmCG8pNHSl
	 eD2pCpKpgGqqw==
Authentication-Results: 64.189.205.92.host.secureserver.net;
	spf=pass (sender IP is 84.180.62.31) smtp.mailfrom=mo@mowerk.net smtp.helo=mo-e15-eos.fritz.box
Received-SPF: pass (64.189.205.92.host.secureserver.net: connection is authenticated)
From: =?UTF-8?q?Timo=20K=C3=B6nnecke?= <mo@mowerk.net>
To: Michael McAllister <me@michaelmcallister.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] arm64: dts: qcom: sm6115: Correct cluster idle state parameters
Date: Sun, 13 Dec 2026 19:25:49 +0100
Message-ID: <20261213182551.1145670-1-mo@mowerk.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179305261663.94591.234076861502971834.capri-dts-v3-1@michaelmcallister.org>
References: <cover.1792840208.git.me@michaelmcallister.org> <179305261663.94591.5491359960257085739.capri-dts-v3-0@michaelmcallister.org> <179305261663.94591.234076861502971834.capri-dts-v3-1@michaelmcallister.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfP/3NPlt7/NIdet19OPm2LrFYtKm82O83eDcxrICoTCTM/MqViAGBrTGyTdyRtwddZ0ESXMI5wBnvfXUU/eOTlhuZs1KgbJ8Ao6JSnhUxsMQ5G3NrbG7
 3kbG4vLwohjdz8YEq0PKY65sr9lt5au68eTuC2IiDch0albablTwI3exuCACkGwzXGUady6XzCFdjd55IwTzwm7pwIoncydjjJFp+WP6nmen50SCB0FU5Gs7
 kS6d1Wxft5wPCvZMxKB81BYb+p6spRtxManTOsRFzhcdRQ5XCuncGJeA9Tu2KSyyO511rh46SZrdp2Nz8egGVYgCjAq6sajHnDFKzVNeNE0Vb75r/aR2UHVx
 PlN7CLS2ZHV3i2jZ5DRaDe0PTixLS9bwUhSB8QHC0ixfwOzNCfkhWFAQ5OhT2AVJj0OCOvxM8I2Uf/YIPOqhU+LHF4BnRPwVAvtKAfHbD7dIYnsA3azirxdk
 38356MU7gc2F7nUa7hPYrlVEgxhMlT0qF8Pakw==

On Mon, 26 Oct 2026 22:10:16 +0000, Michael McAllister wrote:
> arm64: dts: qcom: sm6115: Correct cluster idle state parameters

Tested on a F(x)tec Pro1-X (SM6115), 7.3 and 7.4-rc5: the firmware no
longer rejects the cluster states and s2idle no longer stalls.

Tested-by: Timo Könnecke <mo@mowerk.net> # F(x)tec Pro1-X (SM6115)
